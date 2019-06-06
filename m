From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtbase build fails on darwin
Date: Thu, 06 Jun 2019 19:19:47 +0000
Message-ID: <61585.c499631685@nixpkgs.nixlore.dev>
In-Reply-To: <61585@nixpkgs.nixlore.dev>
References: <61585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61585#issuecomment-499631685
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arximboldi This is a known issue. The `qt512` was never properly introduced on darwin, this is why we still use `qt511` there:

https://github.com/NixOS/nixpkgs/blob/3471705998e7840ea7303454d43f47e5584dacf4/pkgs/top-level/all-packages.nix#L12773-L12774
