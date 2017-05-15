From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Mon, 15 May 2017 06:44:31 +0000
Message-ID: <25709.c301389818@nixpkgs.nixlore.dev>
In-Reply-To: <25709@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#issuecomment-301389818
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use `substituteInPlace` to substitute library name with paths to the libraries. That's how we typically deal with ctypes/cffi in `python-packages.nix`.

In any case, this looks good to me.
