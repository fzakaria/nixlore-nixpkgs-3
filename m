From: "aljones15" <aljones15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Thu, 22 Sep 2016 06:34:14 +0000
Message-ID: <14634.c248823751@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-248823751
X-GitHub-Login: aljones15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-channel (Nix) 1.11.2

nix-env (Nix) 1.11.2

nix-shell (Nix) 1.11.2

is that correct? 

nixos.python35Packages.tornado_4_0_1   python3.5-tornado-4.0.1
nixos.python35Packages.tornado         python3.5-tornado-4.2.1
nixos.python35Packages.tornadokick     python3.5-tornadokick-0.2.1

maybe I sjould try specifying 4.2.1?
