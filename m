From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Sun, 27 Dec 2026 05:40:48 +0000
Message-ID: <607101.c8113065110@nixpkgs.nixlore.dev>
In-Reply-To: <607101@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#issuecomment-8113065110
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we just try to reuse the same module code in stage 1 and stage 2, rather than reimplement largely the same thing again?

@ElvishJerricco: We integrated with the existing `pcscd` module. We used the `networkd` as inspiration to share the implementation but keep distinct options. Hope this is what you meant.
