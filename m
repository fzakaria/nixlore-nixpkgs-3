From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Fri, 22 May 2020 06:25:10 +0000
Message-ID: <88035.c632511641@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-632511641
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, even stranger, if I start or run xpra over ssh to my computer, the problem goes away (although intermittently the menu does not appear on applications). Totaam has added a workaround in the soon to be released xpra 4.0.2 http://xpra.org/trac/changeset/26442/xpra

We can even `(fetchpatch https://xpra.org/trac/changeset/26442/xpra?format=diff&new=26442)`, that's nice.
