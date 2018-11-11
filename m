From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.2 -> 1.5.3
Date: Sun, 11 Nov 2018 13:02:50 +0000
Message-ID: <50229.c437668504@nixpkgs.nixlore.dev>
In-Reply-To: <50229@nixpkgs.nixlore.dev>
References: <50229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50229#issuecomment-437668504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break gitea on aarch64, which was working before: https://hydra.nixos.org/job/nixpkgs/trunk/gitea.aarch64-linux

@GrahamcOfBorg build gitea
