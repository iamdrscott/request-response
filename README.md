# Request-Response message specification

This is a simple example of a complex NIEM message specification.  It defines two message types:

* Request -- for a quantity of one or more items
* Response -- describing the quantity of items provided in response

Each message type defines four message formats:

* Canonical XML
* Canonical JSON 
* Simple XML
* Simple JSON 

The canonical formats have tags and keys with namespace and ISO 11179 element names, such as `msg:RequestID` and `nc:ItemName`.  The simple formats have developer-friendly tags and keys like `id` and `name`.

This repo shows a conventional way of arranging files and directories for a complex message specification.  At the top level:

* manifest.md -- could be *manifest.xml* or *manifest.json* some day, if we write a manifest message spec.  **TBD**
* extension.xsd -- a subset of the NIEM model, plus extension components for all of the message types, in XSD
* extension.cmf -- same model, in CMF
* context.json -- JSON-LD context defining all namespaces in model
* types -- directory of message types defined by this specification

The *types* directory has two sub-directories:

* request -- artifacts for the Request message type
* response -- for the Response message type.  **TBD**

The *request* directory contains:

* subset.xsd -- a subset of the top-level model, with only those components needed for this message type, possibly with different cardinality constraints
* subset.cmf -- same subset model, in CMF
* formats -- directory of message formats defined for this message type

The *formats* directory has four sub-directories:

* xml-canon -- artifacts for the canonical XML format of the request message type
* xml-simple -- for the simplified XML format
* json-canon -- for the canonical JSON format
* json-simple -- for the simplified JSON format

The *xml-canon* directory contains:

* format.xsd -- directory with the XML schema document pile for the message schema.  That schema uses choice instead of substitution, doesn't inherit from structures, etc.
* valid01.xml -- sample valid message in xml-canon format

The *xml-simple* directory contains:

* format.xsd -- XML schema document pile for the simple XML format.  **TBD**
* map-from-canon.xslt
* map-to-canon.xslt -- transforms xml-simple messages to/from xml-canon format
* map.sssom -- mappings from canonical component qnames (`nc:ItemName`) to simple names (`sj:name`).
* valid01.xml -- sample valid message in xml-simple format

The *json-canon* directory contains:

* format.json -- JSON Schema to validate messages in json-canon format
* valid01.json -- sample valid message in json-canon format

The *json-simple* directory contains:

* context.json -- JSON-LD context for this format, mapping simple keys (`name`) to canonical QNames (`nc:ItemName`)
* format.json -- JSON Schema to validate messages in json-simple format.  **TBD**
* map.sssom -- mappings from canonical component qnames (`nc:ItemName`) to simple names (`sj:name`).
* valid01.json -- sample valid message in json-simple format
