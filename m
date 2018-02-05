From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: cleanup, 1.3.3 -> 1.3.5
Date: Mon, 05 Feb 2018 14:49:40 +0000
Message-ID: <34214.c363106419@nixpkgs.nixlore.dev>
In-Reply-To: <34214@nixpkgs.nixlore.dev>
References: <34214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34214#issuecomment-363106419
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this fixes musl and aarch64 for me, but looks like it breaks Darwin.

Looks like upstream is reworking their build to work properly without patches and custom installation phases (including configure script, woo)-- hopefully that wraps up into a release soon.

Closing this for now, although fixing Darwin error is probably not too hard (restore the relevant bit of the patch).
