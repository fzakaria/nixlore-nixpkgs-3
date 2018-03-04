From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: fix asm symlinks
Date: Sun, 04 Mar 2018 18:45:54 +0000
Message-ID: <36303.c370252923@nixpkgs.nixlore.dev>
In-Reply-To: <36303@nixpkgs.nixlore.dev>
References: <36303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36303#issuecomment-370252923
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't noticed anything broken, but without knowing/exploring why this was done originally seemed best to fix it :).

If we're sure it's not useful we can remove this entirely.  Maybe it only helps with broken code? Dunno.
