From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mono: add vulnerabilities
Date: Sun, 22 Apr 2018 22:16:09 +0000
Message-ID: <39344.c383416661@nixpkgs.nixlore.dev>
In-Reply-To: <39344@nixpkgs.nixlore.dev>
References: <39344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39344#issuecomment-383416661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39344&attempt_id=56d27e2c-a80e-4de0-91c8-df8c22d168f6)

The following builds were skipped because they don't evaluate on x86_64-darwin: mono

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "mono-4.0.4.1"
       ];
     }



```
