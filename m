From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 26.12 -> 0.2612.0
Date: Thu, 24 Dec 2026 12:07:59 +0000
Message-ID: <606824.rc5046002020@nixpkgs.nixlore.dev>
In-Reply-To: <606824.patch.0b0e79002ce6@nixpkgs.nixlore.dev>
References: <606824@nixpkgs.nixlore.dev> <606824.patch.0b0e79002ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606824#discussion_r5046002020
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix

`updateScript = nix-update-script { };`

Do we need to remove this?
