From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mono: add vulnerabilities
Date: Sun, 22 Apr 2018 22:16:13 +0000
Message-ID: <39344.c383416664@nixpkgs.nixlore.dev>
In-Reply-To: <39344@nixpkgs.nixlore.dev>
References: <39344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39344#issuecomment-383416664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39344&attempt_id=991ae48b-cdf8-4582-b06a-7211f49ba76b)

The following builds were skipped because they don't evaluate on x86_64-linux: mono

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "mono-4.0.4.1"
       ];
     }



```
