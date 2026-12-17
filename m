From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 17 Dec 2026 15:19:38 +0000
Message-ID: <571896.c7810691281@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-7810691281
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master @Mistyttm. obs-studio moved to by-name in the meantime, `withAngleLibs = true` override now sits in `pkgs/by-name/ob/obs-studio/package.nix`.
