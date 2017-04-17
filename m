From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: init at 1.2.0
Date: Mon, 17 Apr 2017 15:18:54 +0000
Message-ID: <24927.c294507303@nixpkgs.nixlore.dev>
In-Reply-To: <24927@nixpkgs.nixlore.dev>
References: <24927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24927#issuecomment-294507303
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this overlay provides support cross compiler for targets [...]?

Not yet, but we can install extensions for the same target, and installing extension for cross-compiling should be doable by changing a few Nix expressions, as soon as someone is interested in contributing these bits back.
