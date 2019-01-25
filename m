From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Fri, 25 Jan 2019 06:11:05 +0000
Message-ID: <42838.c457467142@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-457467142
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait a bit While I had made sure configs were identical in the initial PR, after the rebase: I 've just run
`nix-build -A linux_latest_hardened.configfile  ~/nixpkgs` and `nix-build -A linux_latest_hardened.configfile  ~/nixpkgs3` (master and PR) and seen some differences. Working on it.
