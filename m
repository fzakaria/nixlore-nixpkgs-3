From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sun, 18 Nov 2018 11:55:54 +0000
Message-ID: <50491.c439687242@nixpkgs.nixlore.dev>
In-Reply-To: <50491@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#issuecomment-439687242
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like vlc [never worked](https://hydra.nixos.org/job/nixpkgs/trunk/vlc.aarch64-linux/all?page=18) on aarch64. We should always fix those cases when we see them. Can you please add a commit disabling the aarch64 platform for the relevant dependency?
