From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: mark as insecure
Date: Fri, 12 Oct 2018 18:52:24 +0000
Message-ID: <48280.c429424872@nixpkgs.nixlore.dev>
In-Reply-To: <48280@nixpkgs.nixlore.dev>
References: <48280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48280#issuecomment-429424872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48280&attempt_id=50ae4533-a293-492a-922a-2f4ea1bfb1f6)

The following builds were skipped because they don't evaluate on aarch64-linux: nheko

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "nheko-0.5.5"
       ];
     }



```
