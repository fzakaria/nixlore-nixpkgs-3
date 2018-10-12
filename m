From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: mark as insecure
Date: Fri, 12 Oct 2018 18:53:01 +0000
Message-ID: <48280.c429425082@nixpkgs.nixlore.dev>
In-Reply-To: <48280@nixpkgs.nixlore.dev>
References: <48280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48280#issuecomment-429425082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48280&attempt_id=cd857d77-2b66-4b87-b264-7c7fa57881a4)

The following builds were skipped because they don't evaluate on x86_64-linux: nheko

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "nheko-0.5.5"
       ];
     }



```
