From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Sat, 23 Feb 2019 13:07:40 +0000
Message-ID: <247.c466647092@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-466647092
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an issue with `gnome-boxes`. After my (unstable) NixOS system is updated I cannot start my virtual machines anymore because the configuration files reference old paths for qemu in `/nix/store`. I have to manually edit the configuration files to update the qemu path so the new location is seen.
