From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow adding extra modules through environment
Date: Tue, 16 Dec 2014 17:24:16 +0000
Message-ID: <5358.c67196721@nixpkgs.nixlore.dev>
In-Reply-To: <5358@nixpkgs.nixlore.dev>
References: <5358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5358#issuecomment-67196721
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To override the pkgs config you can use `NIXPKGS_CONFIG` env variable, which is your `~/.nixpkgs/config.nix` by default.
