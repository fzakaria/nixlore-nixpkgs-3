From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: enable structuredAttrs
Date: Sun, 27 Dec 2026 23:21:34 +0000
Message-ID: <607807.rc5069031092@nixpkgs.nixlore.dev>
In-Reply-To: <607807.rc5068917957@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev> <607807.rc5068917957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807#discussion_r5069031092
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix

> Please put it next to `strictDeps`.

Do you mean put it next to `__structuredAttrs`, or put `__structuredAttrs` next to this? And in which order?
