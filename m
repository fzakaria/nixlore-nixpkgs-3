From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 15 Dec 2026 15:01:28 +0000
Message-ID: <513841.rc4931511027@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3524660888@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3524660888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4931511027
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix

Removed this sed in `postPatch`.

It is no longer needed since upstream rewrote the Linux install in v1.0.1 and the `/usr/local/bin/flm` symlink is now gone.
