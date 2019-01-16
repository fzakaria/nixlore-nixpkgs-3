From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Wed, 16 Jan 2019 07:52:21 +0000
Message-ID: <39356.c454684419@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-454684419
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, consider using `pythonInterpreters.pypy_prebuilt` or `pythonInterpreters.pypy3_prebuilt`. These use `patchelf`ed prebuilt binaries. I am quite sure these work. Unfortunately, fixing the from source builds always takes a lot of time. Note that these prebuilt ones can be used to speed up the building/translation of the other ones.
