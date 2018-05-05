From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Sat, 05 May 2018 23:46:17 +0000
Message-ID: <40006.c386842791@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-386842791
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me. The downloads have always been slow but not as slow as this time.

The build fails with the same hash as for @vcunat  `2dh2hp307iz90969i8r96hdmd0d2v2d5zjp0n3klsn789sd6b3jdznb4mc5ghpm2rpcl48rqakw6apvmhidcahc1zbc1fq6j6a86jqp`.

According to http://releases.mozilla.org/pub/firefox/releases/59.0.3/SOURCE the commit hash we are using is correct for that specific tag (is that the right term with hg?). Also https://hg.mozilla.org/releases/mozilla-release/rev/FIREFOX_59_0_3_RELEASE points to the same.
