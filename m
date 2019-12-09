From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_=F0=9F=99=88=EF=B8=8F_Remove_webkitgtk24x?=
Date: Mon, 09 Dec 2019 16:42:03 +0000
Message-ID: <75040.c563325246@nixpkgs.nixlore.dev>
In-Reply-To: <75040@nixpkgs.nixlore.dev>
References: <75040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75040#issuecomment-563325246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  EDIT: Note that Claws Mail uses webkitgtk with javascript disabled, and therefore does not put its users at risk of known security issues.

While disabling JavaScript will reduce the attack surface greatly, I doubt JavaScriptCore is the only vulnerable component.
