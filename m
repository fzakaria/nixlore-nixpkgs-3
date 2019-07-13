From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keybase{,-gui}: 3.0.0 -> 4.1.0
Date: Sat, 13 Jul 2019 18:38:19 +0000
Message-ID: <64375.c511144541@nixpkgs.nixlore.dev>
In-Reply-To: <64375@nixpkgs.nixlore.dev>
References: <64375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64375#issuecomment-511144541
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm on stable (NixOS 19.03).
> 
> Can you give instructions on how to go about to test this? As a service is involved, I guess I'd have to install the to-be-tested version system-wide rather than simply run it with `nix-shell` or `nix run`.

Precisely! I would point my nixpkgs to this specific PR and rebuild your system with Keybase and kbfs enabled.
