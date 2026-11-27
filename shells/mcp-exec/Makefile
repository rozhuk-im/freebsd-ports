PORTNAME=	mcp-exec
DISTVERSION=	20261129
CATEGORIES=	shells devel

MAINTAINER=	rozhuk.im@gmail.com
COMMENT=	AI2AI: MCP Exec Server - A minimal MCP server for command execution
WWW=		https://github.com/rozhuk-im/mcp-exec

LICENSE=	BSD2CLAUSE
LICENSE_FILE=	${WRKSRC}/LICENSE

USES=		go

USE_GITHUB=	yes
GH_ACCOUNT=	rozhuk-im
GH_TAGNAME=	2a8aeebcd5f3cfbd85a03e9b78f52487dda0acb0

USE_RC_SUBR=	mcp-exec
PKGMESSAGE=	${WRKSRC}/pkg-message
SUB_FILES=	pkg-message

PLIST_FILES=	bin/mcp-exec \
		etc/mcp-exec.ini.sample

do-build:
	@${SETENV} ${MAKE_ENV} ${MAKE} -C ${WRKSRC}

do-install:
	${INSTALL_PROGRAM} ${WRKSRC}/bin/mcp-exec ${STAGEDIR}${PREFIX}/bin
	${INSTALL_DATA} ${WRKSRC}/mcp-exec.ini ${STAGEDIR}${PREFIX}/etc/mcp-exec.ini.sample

.include <bsd.port.mk>
