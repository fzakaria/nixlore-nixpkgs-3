From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 shouldn't import profiles/installation-device.nix
Date: Thu, 20 Jun 2019 20:30:44 +0000
Message-ID: <63576.c504171704@nixpkgs.nixlore.dev>
In-Reply-To: <63576@nixpkgs.nixlore.dev>
References: <63576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63576#issuecomment-504171704
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree not shipping the configuration in that case might be better, if `nixos-generate-config` is sufficient. Is it for aarch64 already, and generates all the magic options properly, like extlinux etc.?

Motd can be a bit more helpful, yeah. Also, we should probably add the information about the manual on tty8, if we don't already do.
