From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Thu, 22 Jan 2015 08:47:48 +0000
Message-ID: <5878.c70988475@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70988475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's probably for a different discussion thread. I believe locking nix-env to nixos-rebuild makes nix-env mostly pointless. If you want some packages locked to your OS version, just put them into `systemPackages` (for single-user setup).
