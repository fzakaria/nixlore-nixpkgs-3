From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: 2.2-3 -> 2.3.0
Date: Mon, 01 May 2017 13:32:09 +0000
Message-ID: <25386.c298333900@nixpkgs.nixlore.dev>
In-Reply-To: <25386@nixpkgs.nixlore.dev>
References: <25386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25386#issuecomment-298333900
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I have done that, too, but still using `/nix/` and `nix-daemon` and also enabling `build-use-sandbox` (as it is called now) in `nix.conf`. There is some fiddling to make sure 
```build-sandbox-paths =  /bin/sh=/nix/store/53h800j8kgpj0a349f7wxa5hgkj1vby2-bash-4.4-p12/bin/bash /nix/store/53h800j8kgpj0a349f7wxa5hgkj1vby2-bash-4.4-p12 /nix/store/78w6a8zinhp7awdmrh5qbvxyci2pb8b4-glibc-2.25```
line is up to date… Actually, I sometimes use an Ubuntu box with Nix set up just like that.
