From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc863 add haskellCompilerName and doc output
Date: Sat, 23 Mar 2019 16:00:00 +0000
Message-ID: <58114.c475881295@nixpkgs.nixlore.dev>
In-Reply-To: <58114@nixpkgs.nixlore.dev>
References: <58114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58114#issuecomment-475881295
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a haskell beginner i don t know the diference between the binary version and other.

The binary versions are downloaded from haskell.org for bootstrapping purposes. Their only purpose is to compile the real compiler from source and they are not supposed to be used for anything else.
