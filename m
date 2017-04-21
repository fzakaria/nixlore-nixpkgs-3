From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_idris_1.0_won=E2=80=99t_compile_files?=
Date: Fri, 21 Apr 2017 08:21:34 +0000
Message-ID: <25076.c296123625@nixpkgs.nixlore.dev>
In-Reply-To: <25076@nixpkgs.nixlore.dev>
References: <25076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25076#issuecomment-296123625
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The short term solution is to add `-L${gmp}/lib` to your `NIX_CFLAGS_LINK`
