From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/opensmtpd: bump test (&build) timeout to 30m from 30s
Date: Wed, 26 Feb 2020 11:59:54 +0000
Message-ID: <81060.c591390664@nixpkgs.nixlore.dev>
In-Reply-To: <81060@nixpkgs.nixlore.dev>
References: <81060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81060#issuecomment-591390664
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean by “the timeout propagates,” but if memory serves me right, I had just grepped for another `meta.timeout` setting somewhere else, built that other thing, and then used proportionality to set the `meta.timeout` option for the opensmtpd test.

So I'm not setting an r+ because I'm not sure I get the issue, but don't have any reason to reject this change either :)
