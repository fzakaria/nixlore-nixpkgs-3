From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono46: mark as insecure (CVE-2018-1002208)
Date: Sun, 28 Oct 2018 21:58:41 +0000
Message-ID: <49369.c433745329@nixpkgs.nixlore.dev>
In-Reply-To: <49369@nixpkgs.nixlore.dev>
References: <49369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49369#issuecomment-433745329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49369&attempt_id=9e99d656-7cdb-4278-bebd-c1f88290043f)

The following builds were skipped because they don't evaluate on x86_64-linux: mono46

Partial log (click to expand)
```
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "mono-4.6.2.16"
       ];
     }



```
