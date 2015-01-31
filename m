From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update path in udev rule of mdadm
Date: Sat, 31 Jan 2015 11:58:24 +0000
Message-ID: <6006.c72315059@nixpkgs.nixlore.dev>
In-Reply-To: <6006@nixpkgs.nixlore.dev>
References: <6006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6006#issuecomment-72315059
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468 it's weird that it's not working for you, as it's patched by nixos: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix#L52
Perhaps you messed up with something else.
