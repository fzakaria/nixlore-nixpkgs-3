From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: impossible to add hooks
Date: Wed, 28 Nov 2018 11:02:53 +0000
Message-ID: <51152.c442407805@nixpkgs.nixlore.dev>
In-Reply-To: <51152@nixpkgs.nixlore.dev>
References: <51152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51152#issuecomment-442407805
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which makes the most sense:

1. Have libvirtd execute hooks from `/etc/libvirt/hooks` (or another location outside of the Nix store).
2. Have configuration options which can be used from `configuration.nix` to set up the hooks.
