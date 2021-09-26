From: "dylanowen" <dylanowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 26 Sep 2021 05:35:40 +0000
Message-ID: <47764.c927235991@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-927235991
X-GitHub-Login: dylanowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty new to Nix and xkb but I've been trying to setup a keyboard layout using custom types. To actually use xkb types applied using this method it seems like we would need to update the `types/complete` file to reference the newly created `types/${name}` file? Is there a better way to do this? If not I can open a PR with the necessary changes once I get a chance to test them.
