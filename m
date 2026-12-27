From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsi: 0.2.0 -> 0.2.0-unstable-2026-08-06
Date: Sun, 27 Dec 2026 18:44:22 +0000
Message-ID: <607580.rc5067889824@nixpkgs.nixlore.dev>
In-Reply-To: <607580.patch.9413c3bbbc76@nixpkgs.nixlore.dev>
References: <607580@nixpkgs.nixlore.dev> <607580.patch.9413c3bbbc76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607580#discussion_r5067889824
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsi/package.nix b/pkgs/by-name/dn/dnsi/package.nix

May need to change this to `nix-update-script { extraArgs = [ "--version=branch" ]; };`
