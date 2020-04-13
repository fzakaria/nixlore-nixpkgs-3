From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: share accounts between certificates
Date: Mon, 13 Apr 2020 23:39:22 +0000
Message-ID: <85185.c613148909@nixpkgs.nixlore.dev>
In-Reply-To: <85185@nixpkgs.nixlore.dev>
References: <85185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85185#issuecomment-613148909
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's up with either of the tests; the AArch64 test [isn't running because I'm not a trusted user](https://logs.nix.ci/?attempt_id=e3f2f51b-771c-4f87-8ad5-3d263cb52e6f&key=nixos%2Fnixpkgs.85185), the x86_64 test is [failing cryptically](https://logs.nix.ci/?attempt_id=340a9bda-b8a5-4b5e-a085-e96ff251b62b&key=nixos%2Fnixpkgs.85185). We know the ACME tests are flaky, so let's hope it's just nondeterminism and spin the wheel again...

@GrahamcOfBorg test acme
