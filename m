From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Sat, 19 Dec 2026 03:27:21 +0000
Message-ID: <583349.r6421271923@nixpkgs.nixlore.dev>
In-Reply-To: <583349@nixpkgs.nixlore.dev>
References: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349#pullrequestreview-6421271923
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The fix is packaged in nixpkgs, but the underlying issue is the U-Boot default memory layout, not a Linux kernel patch.

Have you tried to upstream this patch?
