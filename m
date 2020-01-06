From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "python: gym: 0.15.3 -> 0.15.4"
Date: Mon, 06 Jan 2020 21:58:59 +0000
Message-ID: <77049.c571333514@nixpkgs.nixlore.dev>
In-Reply-To: <77049@nixpkgs.nixlore.dev>
References: <77049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77049#issuecomment-571333514
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the file may be passed to the update script, but the update script skips files which has `fetchFromGitHub` in it: https://github.com/NixOS/nixpkgs/blob/15695df474eb60766f2d8a3768ec6211ec453b62/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py#L242
