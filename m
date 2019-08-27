From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.9.7 -> 0.10.4
Date: Tue, 27 Aug 2019 08:44:13 +0000
Message-ID: <67532.c525203749@nixpkgs.nixlore.dev>
In-Reply-To: <67532@nixpkgs.nixlore.dev>
References: <67532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67532#issuecomment-525203749
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre it did not build on darwin, given you are in the ``extra-known-users`` group, which allow you to build on x86_64 and aarch64. Darwin is little bit restricted, given the sandboxing is not working well on Mac OS X.
