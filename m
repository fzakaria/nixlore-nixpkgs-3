From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Thu, 16 Apr 2020 18:45:37 +0000
Message-ID: <85334.c614830589@nixpkgs.nixlore.dev>
In-Reply-To: <85334@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#issuecomment-614830589
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar hmm, bash-completion still seems to be broken on staging (pytest failure in `test/t/test_nproc.py`).

Is there a fix in master that I could cherry-pick, or a PR towards a branch?
