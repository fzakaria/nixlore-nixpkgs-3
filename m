From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono46: mark as insecure (CVE-2018-1002208)
Date: Sun, 28 Oct 2018 21:56:34 +0000
Message-ID: <49369.c433745179@nixpkgs.nixlore.dev>
In-Reply-To: <49369@nixpkgs.nixlore.dev>
References: <49369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49369#issuecomment-433745179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49369&attempt_id=3b1c163a-939b-42e0-870a-e47564d53f65)

The following builds were skipped because they don't evaluate on x86_64-darwin: mono46

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "mono-4.6.2.16"
       ];
     }



```
