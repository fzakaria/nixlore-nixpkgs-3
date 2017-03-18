From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-4: small improvements on Darwin and elsewhere
Date: Sat, 18 Mar 2017 17:55:27 +0000
Message-ID: <24014.c287562936@nixpkgs.nixlore.dev>
In-Reply-To: <24014@nixpkgs.nixlore.dev>
References: <24014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24014#issuecomment-287562936
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying this on NixOS :

```shell
$ nix-shell -p nox --run "nox-review -k pr 24014"
[...]
error: while querying the derivation named ‘freecell-solver-4.8.0’:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘freecell-solver-4.8.0’ at /home/demo/.nox/nixpkgs/pkgs/games/freecell-solver/default.nix:8:3:
[...]
```
