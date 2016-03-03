From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: use Python3 by default
Date: Thu, 03 Mar 2016 15:24:44 +0000
Message-ID: <13644.c191813457@nixpkgs.nixlore.dev>
In-Reply-To: <13644@nixpkgs.nixlore.dev>
References: <13644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13644#issuecomment-191813457
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I think that's the role of nox-review, but I also did it manually. khard's derivation depends on vdirsyncer and is only [compatible with Python 2](https://github.com/scheibler/khard/blob/master/setup.py#L34): nevertheless, I think there is no reason for khard to depend on vdirsyncer and I will fix that now in another PR.
