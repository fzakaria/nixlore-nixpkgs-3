From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runuser from utillinux doesn't work.
Date: Mon, 18 Apr 2016 22:39:22 +0000
Message-ID: <14701.c211613437@nixpkgs.nixlore.dev>
In-Reply-To: <14701@nixpkgs.nixlore.dev>
References: <14701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14701#issuecomment-211613437
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following line in the NixOS config appears to solve the problem. But it would be nice to have it fixed in the package itself.

Also I know next to nothing about pam so I might be doing something very wrong.

``` nix
security.pam.services.runuser = { };
```
