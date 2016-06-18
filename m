From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_stumpwm:_Added_newer_version_of_stumpwm_from_it?= =?utf-8?q?s_git_repository_(alon=E2=80=A6?=
Date: Sat, 18 Jun 2016 15:47:25 +0000
Message-ID: <16310.c226949269@nixpkgs.nixlore.dev>
In-Reply-To: <16310@nixpkgs.nixlore.dev>
References: <16310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16310#issuecomment-226949269
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to reproduce the problem, I tried `nox-review pr 16310` and `nix-shell -p nox --run "nox-review pr 16310"` and they both worked.
I ran `nix-collect-garbage` and _then_ only I could reproduce the problem.

Any idea on what the problem was on my setup?

Anyhow. I will push the fix  in a minute.
