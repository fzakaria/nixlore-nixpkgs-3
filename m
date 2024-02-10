From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Sat, 10 Feb 2024 16:23:19 +0000
Message-ID: <32279.c1937055525@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1937055525
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround works for me, however I need to hit "Esc" a bunch of times when the Plymouth boot screen appears; is there a Nix-specific way to have `plymouth ask-for-password` run at startup?
