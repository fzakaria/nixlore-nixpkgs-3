From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: ihaskell cannot load files dynamically
Date: Sun, 01 Oct 2017 16:37:45 +0000
Message-ID: <27659.c333389013@nixpkgs.nixlore.dev>
In-Reply-To: <27659@nixpkgs.nixlore.dev>
References: <27659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27659#issuecomment-333389013
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by [`flip gopt_set Opt_BuildDynamicToo`](https://github.com/gibiansky/IHaskell/commit/8447d3aabc4f9b0f06b3e272401caee0c10e9865).
