From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/movim: finalPackage pattern + minor fixups
Date: Thu, 10 Dec 2026 19:56:56 +0000
Message-ID: <591174.rc4878342234@nixpkgs.nixlore.dev>
In-Reply-To: <591174.patch.7348648a21e3@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.patch.7348648a21e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4878342234
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210195656.mL1zE1anoGTKrU0AH_dAxIdh_7dC2r5dTT7-kpIRHZ0@z>

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix

kinda weird logic here, it would be better to throw an xor assertion IMO
