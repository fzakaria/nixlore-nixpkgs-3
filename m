From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: 2.4.12 -> 2.4.14
Date: Thu, 08 Mar 2018 23:55:26 +0000
Message-ID: <36584.c371666133@nixpkgs.nixlore.dev>
In-Reply-To: <36584@nixpkgs.nixlore.dev>
References: <36584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36584#issuecomment-371666133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36584&attempt_id=fb105d5b-fab3-436c-ace3-c4569daa908c)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/lib  /nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin
patching script interpreter paths in /nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.java2groovy-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.groovydoc-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.groovyConsole-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.groovysh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.groovyc-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.grape-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14/bin/.groovy-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/hgasjhbm0zs3z6dn239zjkwn7q3yv575-groovy-2.4.14
```
