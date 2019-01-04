From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 410.78 -> 415.25
Date: Fri, 04 Jan 2019 14:07:07 +0000
Message-ID: <50861.c451452562@nixpkgs.nixlore.dev>
In-Reply-To: <50861@nixpkgs.nixlore.dev>
References: <50861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50861#issuecomment-451452562
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo what I do is merge this branch on a private fork of https://github.com/NixOS/nixpkgs-channels and rebuild with `nixos-rebuild -I nixpkgs=path-to-fork boot`, then reboot.
