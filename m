From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: hardware.nvidia.package option for selecting nvidia package
Date: Sun, 04 Nov 2018 10:19:49 +0000
Message-ID: <49703.c435657556@nixpkgs.nixlore.dev>
In-Reply-To: <49703@nixpkgs.nixlore.dev>
References: <49703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49703#issuecomment-435657556
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this breaks the config for people using `nvidiaXX` in `videoDrivers`.
