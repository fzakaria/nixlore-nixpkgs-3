From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Don't enable vbox guest via deprecated option
Date: Mon, 31 Aug 2015 15:48:52 +0000
Message-ID: <9264.c136412338@nixpkgs.nixlore.dev>
In-Reply-To: <9264@nixpkgs.nixlore.dev>
References: <9264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9264#issuecomment-136412338
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged well before the 15.09 cut. But you still do need to either regenerate `/etc/nixos/hardware-configuration.nix` from scratch or just manually fix that single line in it.
