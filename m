From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_build_of_=E2=80=98/nix/store/sdpf9z3my5phzfn3czhk3p6?= =?utf-8?q?j0xifb1c6-git-2.3.3.drv=E2=80=99_failed?=
Date: Mon, 23 Mar 2015 20:33:54 +0000
Message-ID: <6934.c85182654@nixpkgs.nixlore.dev>
In-Reply-To: <6934@nixpkgs.nixlore.dev>
References: <6934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6934#issuecomment-85182654
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin fix is tricky word. It's not yet clear to me whether that commit fixes the issue or just propagates it elsewhere, as I don't really understand why the previously-used stdenv (which will end up being the final darwin stdenv btw) breaks there :/
