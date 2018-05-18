From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.10.2 -> 0.11.1
Date: Fri, 18 May 2018 13:34:10 +0000
Message-ID: <40720.c390208454@nixpkgs.nixlore.dev>
In-Reply-To: <40720@nixpkgs.nixlore.dev>
References: <40720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40720#issuecomment-390208454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40720&attempt_id=d1463553-51cf-4265-b3c8-be1b3e73e567)

The following builds were skipped because they don't evaluate on aarch64-linux: astroid

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "webkitgtk-2.4.11"
       ];
     }



```
