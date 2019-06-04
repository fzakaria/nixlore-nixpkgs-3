From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: Error opening Spice console, SpiceClientGtk missing
Date: Tue, 04 Jun 2019 21:06:58 +0000
Message-ID: <62647.c498843884@nixpkgs.nixlore.dev>
In-Reply-To: <62647@nixpkgs.nixlore.dev>
References: <62647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62647#issuecomment-498843884
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the executable doesn't have `GI_TYPELIB_PATH` wrapped with the typelibs from `spice-gtk`.
Sounds like maybe https://github.com/NixOS/nixpkgs/issues/56943
