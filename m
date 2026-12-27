From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: enable structuredAttrs
Date: Sun, 27 Dec 2026 22:56:04 +0000
Message-ID: <607807.rc5068917957@nixpkgs.nixlore.dev>
In-Reply-To: <607807.patch.5909d85ca7e3@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev> <607807.patch.5909d85ca7e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807#discussion_r5068917957
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227225604.29NjdYECSGkUg4k6M92ZweYeEENJALEGujKB2nriIuY@z>

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix

Please put it next to `strictDeps`. Some current WIP Xen patches have it there, and this will minimise the diff.
