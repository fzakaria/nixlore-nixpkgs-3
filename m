From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] Revert "arrow-cpp: 0.9.0 -> 0.10.0"
Date: Mon, 03 Sep 2018 19:45:58 +0000
Message-ID: <45991.c418183696@nixpkgs.nixlore.dev>
In-Reply-To: <45991@nixpkgs.nixlore.dev>
References: <45991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45991#issuecomment-418183696
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyarrow actually never built on darwin according to hydra logs, https://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.pyarrow.x86_64-darwin/all , so let's ignore that for now.
