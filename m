From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Mon, 30 Mar 2020 18:12:55 +0000
Message-ID: <83705.c606157856@nixpkgs.nixlore.dev>
In-Reply-To: <83705@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#issuecomment-606157856
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe here?
> 
> https://github.com/NixOS/nixpkgs/blob/ecfb2b41ced59fc107a82dc3a0df288f519c461c/pkgs/build-support/appimage/default.nix#L39

I believe the appimage build support code, at its lowest level, uses this builder.
