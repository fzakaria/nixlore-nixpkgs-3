From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Wed, 11 Aug 2021 11:11:15 +0000
Message-ID: <70177.c896737567@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#issuecomment-896737567
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh of course it's a mass rebuild... I guess I'll split the ~~scfbuild~~ fontforge update into a separate pr.

> I'd like to see the reimplemented script abandoned in favour of getting upstream's version working

If someone else does and documents it, I'll try to maintain it, but my preference is to stay clear of node stuff.

Thanks @OPNA2608 and @kevincox for the contributions!
