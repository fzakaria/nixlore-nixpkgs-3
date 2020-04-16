From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: fix test failures (ZHF)
Date: Thu, 16 Apr 2020 23:58:27 +0000
Message-ID: <85412.c614957878@nixpkgs.nixlore.dev>
In-Reply-To: <85412@nixpkgs.nixlore.dev>
References: <85412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85412#issuecomment-614957878
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabled a few aarch64 tests that were failing. Can see full log at [ofborg #85412 attempt 1](https://logs.nix.ci/?key=nixos/nixpkgs.85412&attempt_id=78b16b75-5e61-454e-a380-2b628060c2eb)
@GrahamcOfBorg build python37Packages.cirq python38Packages.cirq
