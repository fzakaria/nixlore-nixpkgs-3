From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Mon, 08 Apr 2019 19:25:58 +0000
Message-ID: <59124.c480972764@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-480972764
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, thank you for this analysis! This is one of the frustrating things with nixos, because it is not easy to know why some dependency is installed. Those sorts of commands should be in the (advanced) manual, or even be a `nixos-*` command.

The one think I am missing is why in my case is the proprietary jdk installed ? Is openjdk not available for aarch64 (on nix) ?
