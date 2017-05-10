From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: mount private /tmp
Date: Wed, 10 May 2017 11:02:42 +0000
Message-ID: <25670.c300448787@nixpkgs.nixlore.dev>
In-Reply-To: <25670@nixpkgs.nixlore.dev>
References: <25670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25670#issuecomment-300448787
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that I have not tested actual printing with cups

I've just tested printing with `systemd.services.cups.serviceConfig.PrivateTmp = true;`, using the [mfcl2700dncupswrapper](https://github.com/NixOS/nixpkgs/pull/25654), and it works as expected.
