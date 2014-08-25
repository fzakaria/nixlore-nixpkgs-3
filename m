From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate why Python readline doesn't work in some cases.
Date: Mon, 25 Aug 2014 15:06:27 +0000
Message-ID: <3786.c53275922@nixpkgs.nixlore.dev>
In-Reply-To: <3786@nixpkgs.nixlore.dev>
References: <3786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3786#issuecomment-53275922
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: removing `python27Packages.setuptools` from `paths` resolves the issue.
