From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Thu, 28 Jun 2018 02:07:55 +0000
Message-ID: <42060.c400887840@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400887840
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsLocal <3<3<3

Brief pkgsCross testing of musl things looks good too (seems to work same, and have identical hashes, as the much more cumbersome `--arg crossSystem ...` previously needed (although often I ended up stashing that in a file)).  Anyway, woohoo!
