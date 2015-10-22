From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ndg-httpsclient:_attribute_=E2=80=98bsd=E2=80=99_missing?=
Date: Thu, 22 Oct 2015 10:34:33 +0000
Message-ID: <10530.c150175478@nixpkgs.nixlore.dev>
In-Reply-To: <10530@nixpkgs.nixlore.dev>
References: <10530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10530#issuecomment-150175478
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou i tried to test another PR (https://github.com/NixOS/nixpkgs/pull/10499) and got the error above. i don't see how `ndg-httpsclient` is a dependency of `lmdb` or does that informations get evaluated for all packages?

you can use **nox** to easily test PRs like you can see above.
before creating a PR you can test with `nix-env -i python2.7-gplaycli-0.1.2 -f ~/nixpkgs/`

the problem is solved, thank you! :+1:
