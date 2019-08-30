From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd: Fix x-initrd-mount flakiness
Date: Fri, 30 Aug 2019 22:46:31 +0000
Message-ID: <67798.c526771274@nixpkgs.nixlore.dev>
In-Reply-To: <67798@nixpkgs.nixlore.dev>
References: <67798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67798#issuecomment-526771274
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test [failure on `aarch64-linux`](https://logs.nix.ci/?key=nixos/nixpkgs.67798&attempt_id=2f3361ab-045f-4f02-8697-7d8f86cba4a4) is unrelated to this and the failing subtest was introduced in 8e923dfe36c9dea007f8ff709be3d47e5d5ef8e1 (#66482).
