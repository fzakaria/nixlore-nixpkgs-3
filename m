From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita 4.2.2 fails to build
Date: Fri, 26 Jul 2019 15:53:19 +0000
Message-ID: <65420.c515506321@nixpkgs.nixlore.dev>
In-Reply-To: <65420@nixpkgs.nixlore.dev>
References: <65420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65420#issuecomment-515506321
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there something wrong on my system, since krita tries to build openjpeg-1.5.2 instead of 2.3.1 which build if I run `nix-build -A openjpeg`.

I don't see any specific version pinning in krita, it just refers to the openjpeg package.
