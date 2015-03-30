From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Mon, 30 Mar 2015 21:59:38 +0000
Message-ID: <6821.c87846216@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87846216
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy has also raised the point that #6947 doesn't address the case of multiple output derivations where libs aren't in the same output as `$prefix`.
