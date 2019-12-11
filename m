From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Retroshare not installing on nixos 20.03
Date: Wed, 11 Dec 2019 07:01:35 +0000
Message-ID: <75481.c564408078@nixpkgs.nixlore.dev>
In-Reply-To: <75481@nixpkgs.nixlore.dev>
References: <75481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75481#issuecomment-564408078
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Here is the  --show-trace  of it when trying to install via nix-env:**
nix-env -iA nixos.retroshare --show-trace 
installing 'retroshare-0.6.2'
error: while evaluating the attribute 'handled' at /nix/store/qj16z9na0qazcarlbz3bjyjzxw06hli7-nixos-20.03pre204199.3140fa89c51/nixos/pkgs/stdenv/generic/check-meta.nix:251:7:
while evaluating 'handleEvalIssue' at /nix/store/qj16z9na0qazcarlbz3bjyjzxw06hli7-nixos-20.03pre204199.3140fa89c51/nixos/pkgs/stdenv/generic/check-meta.nix:147:38, called from /nix/store/qj16z9na0qazcarlbz3bjyjzxw06hli7-nixos-20.03pre204199.3140fa89c51/nixos/pkgs/stdenv/generic/check-meta.nix:252:14:
Package ‘retroshare-0.6.2’ in /nix/store/qj16z9na0qazcarlbz3bjyjzxw06hli7-nixos-20.03pre204199.3140fa89c51/nixos/pkgs/applications/networking/p2p/retroshare/default.nix:52 is marked as broken, refusing to evaluate.
