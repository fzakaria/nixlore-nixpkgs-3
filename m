From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: enable structuredAttrs
Date: Sun, 27 Dec 2026 23:21:57 +0000
Message-ID: <607807.rc5069034524@nixpkgs.nixlore.dev>
In-Reply-To: <607807.rc5068920463@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev> <607807.rc5068920463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807#discussion_r5069034524
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix

makeFlags in general. It stopped being treated as individual flags and Xen ended up ignoring the flags. This was a while back, so it could be fixed now, but I'd appreciate a diffoscope.
