From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Understanding systemd integration in nixos
Date: Sat, 17 Dec 2016 21:23:13 +0000
Message-ID: <21248.c267787656@nixpkgs.nixlore.dev>
In-Reply-To: <21248@nixpkgs.nixlore.dev>
References: <21248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21248#issuecomment-267787656
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A good entrypoint is https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix; the build uses a specific checkout of our systemd repo, it's just not tagged.
