From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start nix-shell with "waf" package
Date: Fri, 19 Feb 2021 16:54:26 +0000
Message-ID: <79909.c782200719@nixpkgs.nixlore.dev>
In-Reply-To: <79909@nixpkgs.nixlore.dev>
References: <79909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79909#issuecomment-782200719
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to work with nix-shell now:
```
# nix-shell -p waf -I nixpkgs=channel:nixpkgs-unstable --run waf 
Error: Cannot unpack waf lib into /nix/store/lrq4kj81mc01rjdwkhj4b1s603bwqhw5-waf-2.0.20/bin/.waf3-2.0.20-72ad4a876e330a75f9f770e532535c96
Move waf in a writable directory
```
