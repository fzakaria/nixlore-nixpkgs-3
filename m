From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Sat, 16 Sep 2023 16:01:19 +0000
Message-ID: <47340.c1722259823@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-1722259823
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `enablePlasmaBrowserIntegration` expected to work with`librewolf`?

Yes, it should just be `config.librewolf.enablePlasmaBrowserIntegration=true` if it weren't for this bug.
