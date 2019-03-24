From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to write a derivation for a stack application
Date: Sun, 24 Mar 2019 10:11:46 +0000
Message-ID: <57942.c475945083@nixpkgs.nixlore.dev>
In-Reply-To: <57942@nixpkgs.nixlore.dev>
References: <57942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57942#issuecomment-475945083
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix does not support building packages with Stack. There are several hard problems that would need to be fixed and I am not sure whether anyone is actually working on that. At the moment, the build system of choice is *Cabal*.
