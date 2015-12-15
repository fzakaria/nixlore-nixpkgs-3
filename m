From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the bash patch 42 hash as it change upstream
Date: Tue, 15 Dec 2015 20:04:07 +0000
Message-ID: <11751.c164880070@nixpkgs.nixlore.dev>
In-Reply-To: <11751@nixpkgs.nixlore.dev>
References: <11751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11751#issuecomment-164880070
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already fixed in staging, and we're mirroring the old file temporarily (which should get picked up automatically by the build substitution mechanism). We avoided putting it straight into master to avoid a mass rebuild.
