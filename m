From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfmod module
Date: Tue, 18 Dec 2018 16:12:19 +0000
Message-ID: <52484.c448275802@nixpkgs.nixlore.dev>
In-Reply-To: <52484@nixpkgs.nixlore.dev>
References: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484#issuecomment-448275802
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I wouldn't quite put it like that. How should my desktop environment know that this one specific gtk program needs gconf? Especially for the newbie user, they'd just see that installing a specific package resulted in a runtime error every time they wanted open a file with it. And introducing a "hidden" feature like `programs.legacy.gconf.enable` wouldn't really help there either.

pdfmod being a dead package is certainly a valid point, however. In the interest of keeping nixpkgs relatively clean of such packages, maybe we should instead just completely remove it?
