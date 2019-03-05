From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parted: build failure
Date: Tue, 05 Mar 2019 12:44:00 +0000
Message-ID: <56737.c469666283@nixpkgs.nixlore.dev>
In-Reply-To: <56737@nixpkgs.nixlore.dev>
References: <56737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56737#issuecomment-469666283
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why I've made sure to build from the directory instead of the channels - that should have been enough for purity, should it not? Otherwise I would expect the `doCheck = false` overlay that I created as a reaction to first encountering this to hide the error. I've defined all my overlays via nixpkgs.overlays, there are none in `.config/nixpkgs/overlays`.
I've also made sure to ťry with both a nix-daemon of version 2.1.3 and 2.2.
The only idea I have left is the kernel version??
