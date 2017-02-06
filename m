From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add documentation for XFCE
Date: Mon, 06 Feb 2017 10:50:46 +0000
Message-ID: <22491.c277647950@nixpkgs.nixlore.dev>
In-Reply-To: <22491@nixpkgs.nixlore.dev>
References: <22491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22491#issuecomment-277647950
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build the docs:

`nix-build -A manual.x86_64-linux nixpkgs/nixos/release.nix`
