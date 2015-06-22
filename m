From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3cmd: ERROR: [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Mon, 22 Jun 2015 06:48:25 +0000
Message-ID: <8431.c114022131@nixpkgs.nixlore.dev>
In-Reply-To: <8431@nixpkgs.nixlore.dev>
References: <8431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8431#issuecomment-114022131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it "regresses" for me on some other locations, too (tried local https://seznam.cz), but most importantly, https://nixos.org is OK ;-)

After picking just the openssl bump 415407bd93 it curls all these again. I can't see anything relevant in the news file https://github.com/openssl/openssl/blob/OpenSSL_1_0_1-stable/NEWS#L16, but I guess that the behavior of only a few versions in-between was wrong.
