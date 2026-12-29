From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sh (march)
Date: Tue, 29 Dec 2026 12:53:59 +0000
Message-ID: <451983.c8186138133@nixpkgs.nixlore.dev>
In-Reply-To: <451983@nixpkgs.nixlore.dev>
References: <451983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451983#issuecomment-8186138133
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now `python314.pkgs.sh` passes on Hydra, but fails two tests (`test_bad_sig_raise_exception` and `test_ok_code_ignores_bad_sig_exception`) if I try to `--check` it locally. Re: timing: even on a fast otherwise-idle system with `-j1`.
