From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Wed, 25 Nov 2020 01:42:00 +0000
Message-ID: <87895.c733408324@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-733408324
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this issue is gone for me
early october i tried installing firefox-wayland via systemPackages in configuration.nix but that didn't help
since then i've switched from i think firefox-wayland 82.0.0 installed via nix-env to 83 installed via systemPackages from nixos-unstable
(and had a long overdue reboot)
and it now works for me as well
i'm not immediately seeing an obvious change to the package to explain this though...
