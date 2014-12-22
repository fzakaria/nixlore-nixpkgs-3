From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added package attribute to ejabberd.nix module
Date: Mon, 22 Dec 2014 09:56:27 +0000
Message-ID: <5351.c67819702@nixpkgs.nixlore.dev>
In-Reply-To: <5351@nixpkgs.nixlore.dev>
References: <5351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5351#issuecomment-67819702
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No @sjmackenzie see for example https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ejabberd.nix#L57 You see, it doesn't use the `package` option you have added. It always uses the pkgs one.

Look around nixos services that use this kind of `package` option.
