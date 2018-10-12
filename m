From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: mark as insecure
Date: Fri, 12 Oct 2018 18:55:01 +0000
Message-ID: <48281.c429425717@nixpkgs.nixlore.dev>
In-Reply-To: <48281@nixpkgs.nixlore.dev>
References: <48281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48281#issuecomment-429425717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48281&attempt_id=a9bc570b-b902-4813-b40c-6ea52bef5390)

The following builds were skipped because they don't evaluate on aarch64-linux: nheko

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "nheko-0.6.2"
       ];
     }



```
