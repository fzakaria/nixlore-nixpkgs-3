From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: mark as insecure
Date: Fri, 12 Oct 2018 18:55:22 +0000
Message-ID: <48281.c429425820@nixpkgs.nixlore.dev>
In-Reply-To: <48281@nixpkgs.nixlore.dev>
References: <48281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48281#issuecomment-429425820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48281&attempt_id=85110238-e08c-46e6-a12f-b3e95352a16d)

The following builds were skipped because they don't evaluate on x86_64-linux: nheko

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "nheko-0.6.2"
       ];
     }



```
