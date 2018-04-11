From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_xfce4-13.libxfce4util_broken_on_latest_unstable:_=E2=80=98Y?= =?utf-8?q?ou_must_have_"autoconf"_installed_on_your_system.=E2=80=99?=
Date: Wed, 11 Apr 2018 22:59:14 +0000
Message-ID: <37991.c380621853@nixpkgs.nixlore.dev>
In-Reply-To: <37991@nixpkgs.nixlore.dev>
References: <37991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37991#issuecomment-380621853
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedNativeBuildInputs` seems to be broken, when I replace that with `propagatedBuildInputs` in `xfce4-dev-tools` derivation, everything builds again.
