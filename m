From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Sat, 22 Apr 2017 12:06:12 +0000
Message-ID: <22014.c296368863@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-296368863
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an example configuration.nix somewhere?

The one in the sd-image just imports the sd-image expression, but it is
not clear to me, how would I go from there to my own configuration?
E.g. nixos-hardware repo does show only sample config for rpi2 but not
for rpi3.  Simply trying to enable ssh with that default import does not
work, for example.
