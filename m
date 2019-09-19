From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: 1.9.2 -> 1.9.3
Date: Thu, 19 Sep 2019 10:09:58 +0000
Message-ID: <69053.c533063422@nixpkgs.nixlore.dev>
In-Reply-To: <69053@nixpkgs.nixlore.dev>
References: <69053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69053#issuecomment-533063422
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works fine
```
https://github.com/NixOS/nixpkgs/pull/69053
1 package were build:
openttd

$ nix-shell /home/teto/.cache/nix-review/pr-69053/shell.nix
warning: unknown setting 'sandbox-fallback'

(ins)[nix-shell:~/.cache/nix-review/pr-69053]$ results/openttd/bin/
openttd           .openttd-wrapped  

(ins)[nix-shell:~/.cache/nix-review/pr-69053]$ results/openttd/bin/openttd 
```
