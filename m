From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samsung cups drivers fail to build due tu cups/gcc package changes (multiple outputs)
Date: Wed, 02 Nov 2016 14:54:53 +0000
Message-ID: <16238.c257888925@nixpkgs.nixlore.dev>
In-Reply-To: <16238@nixpkgs.nixlore.dev>
References: <16238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16238#issuecomment-257888925
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr your PR worked for me, brilliant.

@nckx I wouldn't advise closing this just yet, as the original issue (the samsung-unified-linux-driver_1_00_37 package failing to build) hasn't been addressed. I've sent a [PR](https://github.com/NixOS/nixpkgs/pull/20092) with the contents of https://github.com/jokogr/nixpkgs/commit/c41e771a388dca6cb5f15edab2fd36fd6f96c8a8, which does build correctly and printing appears to work on M2875FD and M2675FN devices.
