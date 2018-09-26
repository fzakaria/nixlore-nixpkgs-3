From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] significantly reduce size of bootstrap gcc and binutils
Date: Wed, 26 Sep 2018 22:00:53 +0000
Message-ID: <36383.c424884179@nixpkgs.nixlore.dev>
In-Reply-To: <36383@nixpkgs.nixlore.dev>
References: <36383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36383#issuecomment-424884179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved conflicts and tweaked tarball generation to be smaller but not require more resources during decompression.  Don't have updated numbers for this yet (rebuilding) but in other uses I've found it makes a small difference and doesn't take inordinate amount of time :).
