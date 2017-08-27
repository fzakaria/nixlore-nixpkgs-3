From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils/coreutils
Date: Sun, 27 Aug 2017 00:07:03 +0000
Message-ID: <28114.c325168811@nixpkgs.nixlore.dev>
In-Reply-To: <28114@nixpkgs.nixlore.dev>
References: <28114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28114#issuecomment-325168811
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't introduce this as a NixOS option. This rewrite is not compatible with the GNU coreutils. This will certainly break NixOS. The package override will break lots of packages and will trigger a full rebuild anyway.

Packaging these for testing is fine. :+1:
