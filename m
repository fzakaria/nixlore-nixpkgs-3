From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails: No space left on device
Date: Sat, 20 Jan 2018 22:30:49 +0000
Message-ID: <34091.c359207242@nixpkgs.nixlore.dev>
In-Reply-To: <34091@nixpkgs.nixlore.dev>
References: <34091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34091#issuecomment-359207242
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My machine also began building LibreOffice itself today, but well after the job succeeded again. It succeeded 11h ago, but when I do a `nix-shell -p libreoffice` right now it builds it, instead of using the cache.
