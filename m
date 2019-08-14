From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pypy.withPackages_can=E2=80=99t_import_packages?=
Date: Wed, 14 Aug 2019 12:52:39 +0000
Message-ID: <39356.c521233050@nixpkgs.nixlore.dev>
In-Reply-To: <39356@nixpkgs.nixlore.dev>
References: <39356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39356#issuecomment-521233050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good that we're not using `PYTHONHOME` anymore but `NIX_PYTHONPATH` ;-)
The latter is implemented in a `sitecustomize.py`
