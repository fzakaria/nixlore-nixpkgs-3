From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioimaplib: init at 0.7.13
Date: Thu, 08 Feb 2018 13:35:29 +0000
Message-ID: <34596.c364112810@nixpkgs.nixlore.dev>
In-Reply-To: <34596@nixpkgs.nixlore.dev>
References: <34596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34596#issuecomment-364112810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this package is broken on Darwin and on aarch64.
I have opened an upstream issue: https://github.com/bamthomas/aioimaplib/issues/32

@GrahamcOfBorg build python3.pkgs.aioimaplib
