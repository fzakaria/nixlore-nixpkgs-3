From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Sat, 14 Feb 2026 18:15:45 +0000
Message-ID: <81418.c3902307943@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-3902307943
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listing some issues that will help speed up the packaging proccess:
- https://github.com/NixOS/nix/pull/9163 (useful for nix-init)
- https://github.com/nix-community/nix-init/issues/424
- https://github.com/nix-community/nix-init/issues/683 (required to package stuff not limited to go, rust, python)
