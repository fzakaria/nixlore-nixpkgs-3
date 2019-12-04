From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/munin: port to python
Date: Wed, 04 Dec 2019 09:02:19 +0000
Message-ID: <74935.c561543335@nixpkgs.nixlore.dev>
In-Reply-To: <74935@nixpkgs.nixlore.dev>
References: <74935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74935#issuecomment-561543335
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn't remove assertions to fix the test. Port the whole test and let it fail.
