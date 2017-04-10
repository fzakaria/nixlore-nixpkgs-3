From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 10 Apr 2017 18:44:58 +0000
Message-ID: <24711.c293042133@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-293042133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my hardware-configuration.nix it has the line

`  boot.kernelModules = [ "kvm-intel" ];`

could that be causing Nvidia to not work?
