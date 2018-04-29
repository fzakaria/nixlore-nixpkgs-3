From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-gi Haskell package fails to build
Date: Sun, 29 Apr 2018 17:22:20 +0000
Message-ID: <37724.c385266802@nixpkgs.nixlore.dev>
In-Reply-To: <37724@nixpkgs.nixlore.dev>
References: <37724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37724#issuecomment-385266802
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which channel are you using to perform this build?

Note that ghc 8.4.1 is not a supported compiler in NixOS. We ship it, but it's not actually used anywhere and therefore it's not nearly as reliable as the proper `haskellPackages` builds.
