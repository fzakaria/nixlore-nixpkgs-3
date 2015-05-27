From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.9 urlopen error [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Wed, 27 May 2015 23:31:32 +0000
Message-ID: <7124.c106109315@nixpkgs.nixlore.dev>
In-Reply-To: <7124@nixpkgs.nixlore.dev>
References: <7124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7124#issuecomment-106109315
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I have just run into this issue while packaging `aurora`. The error still persists with `SSL_CERT_FILE` set. I'm running latest `nixos-unstable-small (15.06pre63074.6276eba)` so I don't think this is platform specific.
