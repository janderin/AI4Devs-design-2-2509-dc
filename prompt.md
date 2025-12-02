
---

## 1º Prompt: Generación HdU (chat.z.ai GML 4.6 y DeepSeek)

#### Prompt
> Eres un experto Product Owner. Con estos dos documentos que te adjunto (docs/LTI-DC. DeepSeek.md. docs/LTI-DC. Z.ai.md) basados en una definición de un producto ATS, necesito que conformes todo el conjunto de Historias de Usuarios (HdU) definiendo una prioridad clara entre ellas. Pon especial foco, no sólo en las funcionalidades básicas si no también en las funcionalidades de valor añadido. También, incluye todo lo relacionado con despliegue de la solución tanto en un entorno local (de desarrollo) como en un entorno productivo (AWS).

### Resultados y comentarios

Ambos modelos, generaron un listado de HdU bastante interesantes. Sin embargo, tuve problemas al solicitar que cambiaran prioridades o que agruparan HdU en distintas épicas. Por ejemplo, ambos modelos me propusieron una épica específica para las tareas de valor añadido. Con este prompt y otros similares, no conseguí el efecto deseado:

#### Prompt
> Elimina la épica "Valor Añadido" y distribuye las HdU de esa épica entre el resto de épicas ya existentes agrupándolas por similitud de funcionalidad.

También curioso que habiendo ofrecidos ambos LLM un modelo de negocio freemium, ninguno definiera Epicas/HdU para contemplar todo lo relacionado con economics pero añadiendo este prompt, el listado de HdU definidas en ambos modelos era muy coherente:

#### Prompt
> ¿Podrías añadir una Epica de economics?
> Como quiero ser disruptivo, no sólo integración con Paypal o Stripe sino, también, permitir pago en cripto moneda con una moneda propia "talentcoint"
> Este módulo de economics debe, permitir también el pago recurrente, generación de factura a empresa cumpliendo normativa verifactu así como impagos o recobros.

Al final, después de mucha prueba y error, lo que mejor que me funcionó fue generar el fichero docs/HdU.md por mi cuenta.

## 2º Prompt: Priorización

#### Prompt

> Necesitaría que establecieras una priorización de todas las HdU poniendo foco en disponer de un MVP lo antes posible.

### Resultados y comentarios
Realmente, bastante bien el resultado obtenido (fichero results/priorization.md)


## 3º Prompt: Generación de Tareas/Tickets

Quizás, por ser versión gratuita, quizás, por limitación de tokens, no me ha funcionado ninguna estrategia que apliqué. La primera fue usar el fichero docs/HdU.md completo y que generara las distintas tareas con prompts de este estilo:

#### Prompt
> Como arquitecto de sistemas, necesito que hagas un desglose completo de tareas técnicas de todas y cada una de las HdU teniendo en cuenta que:
> - Javascript será el lenguaje de programación tanto para FrontEnd como BackEnd, 
> - Preferible React como framework de desarrollo. 
> - El Back proporcionará una API REST (open API) que será consumida por el Front. 
> - La BBDD será PostgreSQL 
> - Utilizaremos servicios de AWS (Como requisito, queremos lo más servicio auto gestionado posible). 

> Incluye todas las tareas que se te ocurran (modelo de datos, API, UX/UI, etc..) y si tienes alguna duda, pregúntame para resolverla.

Este prompt, directamente, empezó a producir tanto código (componentes, services, estructura de proyecto) como las sentencias SQL para crear las tablas y mi objetivo era otro, definir las tareas.

Por otro lado, la definición del modelo de datos era muy parcial e independiente sin tener en cuenta todas las posibles relaciones existentes. Claro ejemplo, tablas relacionadas con users/roles/profile (para autenticación y autorización) y tablas relacionadas con  candidates sin una relacional n-m entre ellas.

#### Prompt

> Como arquitecto de sistemas, te adjunto un listado de Historias de Usuario que necesito desgloses en tareas técnicas. Necesito el desglose de las tareas Front y Back así como modelo de datos, EndPoints de API así como componentes. No quiero el detalle (no me generes código ni query SQL de creación de tabla), sólo qué servicio, controlador, vista es necesario desarrollar dentro de una estructura de proyecto. Necesito que le des formato SCRUM con el listado de tareas. Utiliza nomenclatura en inglés tanto para las tablas como para la API como para los componentes o servicios que serán necesarios desarrollar

Prompts de este estilo nunca me generaban un listado completo. Siempre cortaba alguna que otra HdU. Separando las HdU de una en una o agrupándolas por prioridad, tampoco conseguía el efecto deseado. O bien trabaja de forma, totalmente, independiente, sin tener en cuenta relaciones entre distintas HdU o bien perdía HdUs.

#### Prompt
> Necesito que dividas este fichero (results/HdU.md) en:
1. Tantos ficheros como HdU.
2. Tantos ficheros como prioridades.

#### Prompt

> Como arquitecto de sistemas, necesito que desgloses para cada HdU que estoy enviando las tareas Front y Back así como modelo de datos, EndPoints de API así como componentes. No quiero el detalle (no me generes código), sólo que servicio, controlador, vista es necesario desarrollar dentro de una estructura de proyecto. (results/HDU_1.md)

Al final, cambio de modelo a Gemini 3.0

> Como arquitecto de sistemas, te adjunto un listado de Historias de Usuario que necesito desgloses en tareas técnicas. Necesito el desglose de las tareas Front y Back así como modelo de datos, EndPoints de API así como componentes. No quiero el detalle (no me generes código ni query SQL de creación de tabla), sólo qué servicio, controlador, vista es necesario desarrollar dentro de una estructura de proyecto. Necesito que le des formato SCRUM con el listado de tareas. Utiliza nomenclatura en inglés tanto para las tablas como para la API como para los componentes o servicios que serán necesarios desarrollar.

El resultado fue un fichero .csv por cada una de las épicas existentes.

