From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: avoid double-wrapping
Date: Sat, 22 Aug 2020 20:27:51 +0000
Message-ID: <88021.c678690147@nixpkgs.nixlore.dev>
In-Reply-To: <88021@nixpkgs.nixlore.dev>
References: <88021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88021#issuecomment-678690147
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The absence of double-wrapping breaks `/nix/store/57w6i6jh5jscq4ns8nnd5hkds975k82h-xpra-4.0.2/lib/python3.8/site-packages/xpra/platform/xposix/paths.py:163`. This can be mitigated with an environment variable though, so I'll do that.
