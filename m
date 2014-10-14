From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python ecosystem improvements (placeholder issue)
Date: Tue, 14 Oct 2014 08:36:58 +0000
Message-ID: <1819.c59007744@nixpkgs.nixlore.dev>
In-Reply-To: <1819@nixpkgs.nixlore.dev>
References: <1819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1819#issuecomment-59007744
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevinburke once #4495 is merged, using `pythonFull` will mean readline support. For now you can use `python` and specify `python.modules.readline` as buildInput for your expressions.
