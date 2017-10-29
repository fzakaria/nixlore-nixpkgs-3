From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE - no audio devices listed
Date: Sun, 29 Oct 2017 18:40:51 +0000
Message-ID: <29056.c340284214@nixpkgs.nixlore.dev>
In-Reply-To: <29056@nixpkgs.nixlore.dev>
References: <29056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29056#issuecomment-340284214
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that should work... unstable seems rather stable at the moment.... also with atomic upgrades you can go back.

1. Update channel to unstable: `nix-channel --add https://nixos.org/channels/nixos-unstable nixos`
2. Do the update: `nixos-rebuild switch --upgrade`

Probably you'll have to restart or at least restate the x11 session....
