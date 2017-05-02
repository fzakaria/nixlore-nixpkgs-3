From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: setuptools can fetch from PyPI
Date: Tue, 02 May 2017 08:12:39 +0000
Message-ID: <25428.c298546033@nixpkgs.nixlore.dev>
In-Reply-To: <25428@nixpkgs.nixlore.dev>
References: <25428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25428#issuecomment-298546033
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok. I think sandboxing is way more simple and powerful protection against such impurities than fixing all edge cases one by one. We're trading miliseconds of build (machine) time for hours of (human) development time.
