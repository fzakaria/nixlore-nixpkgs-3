From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nested virtualisation hangs the VM
Date: Wed, 08 Jan 2020 06:32:27 +0000
Message-ID: <76839.c571910835@nixpkgs.nixlore.dev>
In-Reply-To: <76839@nixpkgs.nixlore.dev>
References: <76839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76839#issuecomment-571910835
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken backport in 4.19.78, fixed in 4.19.79, see eff3a54aae6815583d139dd22417e3d706ef6490 in the stable kernel repository.
Solution: update your installation to latest nixos stable and reboot the machine, current nixos stable already has a fixed kernel.
