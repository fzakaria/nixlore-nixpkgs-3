From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_0: init at 3.0.0
Date: Mon, 12 Aug 2019 11:55:55 +0000
Message-ID: <66452.c520394963@nixpkgs.nixlore.dev>
In-Reply-To: <66452@nixpkgs.nixlore.dev>
References: <66452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66452#issuecomment-520394963
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not defaulting to this version and staying on 2_9 instead? Is there software that is not compatible with this new release? Any other reasons?

As far as I am aware, there are no incompatibilities. 2.9 is still supported, so there is no pressure to upgrade immediately. (Although some entries [in the change log](https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-3.0.0-relnotes.txt) sound quite severe and I am not whether 2.9 is affected.) On the other hand, I don’t see any downsides to upgrading the default, apart from more rebuilds.
