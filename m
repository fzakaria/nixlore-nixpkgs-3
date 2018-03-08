From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cvs login on HighSierra gives Illegal instruction: 4
Date: Thu, 08 Mar 2018 16:05:31 +0000
Message-ID: <36532.c371533474@nixpkgs.nixlore.dev>
In-Reply-To: <36532@nixpkgs.nixlore.dev>
References: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-371533474
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried in a pure nix-shell, if that helps in any way:
```
$ nix-shell --pure -p cvs

[nix-shell:~]$ cvs login
Illegal instruction: 4
```
