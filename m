From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.26.1 -> 2.26.2 (security, CVE-2020-11008)
Date: Tue, 21 Apr 2020 10:39:03 +0000
Message-ID: <85666.c617098973@nixpkgs.nixlore.dev>
In-Reply-To: <85666@nixpkgs.nixlore.dev>
References: <85666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85666#issuecomment-617098973
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~WIP: Regression in the AArch64 test.~~
No regression: Seems to only fail on `@GrahamcOfBorg` (https://github.com/NixOS/nixpkgs/runs/592580808) and not on Hydra (https://hydra.nixos.org/job/nixpkgs/trunk/git.aarch64-linux/all).
