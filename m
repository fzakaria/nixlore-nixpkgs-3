From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Thu, 24 Nov 2016 21:40:21 +0000
Message-ID: <20631.c262847605@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262847605
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @mdaiter I think `overrideAttrs` is the preferred function now. It overrides the call to `mkDerivation` instead of the call to `derivation` if I understood correctly.
