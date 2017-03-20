From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling texture floats in Mesa
Date: Mon, 20 Mar 2017 20:43:33 +0000
Message-ID: <24116.c287891608@nixpkgs.nixlore.dev>
In-Reply-To: <24116@nixpkgs.nixlore.dev>
References: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116#issuecomment-287891608
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that first but apparently it's missing the override:
```
nix-repl> :l <nixpkgs>
Added 7224 variables.

nix-repl> mesa_drivers.override
error: attribute ‘override’ missing, at (string):1:1
```
