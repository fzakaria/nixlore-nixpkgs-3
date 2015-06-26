From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing a stdenv as part of the system configuration to avoid bootstrap dependencies
Date: Fri, 26 Jun 2015 09:45:52 +0000
Message-ID: <8504.c115614121@nixpkgs.nixlore.dev>
In-Reply-To: <8504@nixpkgs.nixlore.dev>
References: <8504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8504#issuecomment-115614121
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want stdenv to be kept, you can set

```
system.extraDependencies = [ pkgs.stdenv ];
```
