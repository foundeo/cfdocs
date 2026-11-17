<cfset request.canonical_url = "https://cfdocs.org/guides/">
<div class="container">
	<h1>CFML / ColdFusion Guides</h1>
	<p class="lead">Full listing of all guides on <a href="https://cfdocs.org/">cfdocs.org</a></p>
</div>
<div class="container">
    <ul>
        <cfloop collection="#application.guides#" item="guide">
            <cfoutput><li><a href="#linkTo(guide)#">#encodeForHTML(application.guides[guide])#</a></li></cfoutput>
        </cfloop>
    </ul>
</div>