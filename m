From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stb: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 12:26:09 +0000
Message-ID: <595633.rc4810958511@nixpkgs.nixlore.dev>
In-Reply-To: <595633.patch.04afcbf2f372@nixpkgs.nixlore.dev>
References: <595633@nixpkgs.nixlore.dev> <595633.patch.04afcbf2f372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595633#discussion_r4810958511
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205122609.XOBVKAsOlaPnhnPyvvjWdOv1yqenkHVj6WSM5vgwqo4@z>

> diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix

Would `lib.licenses.OR` work here programatically?
