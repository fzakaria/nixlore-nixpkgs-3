From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Wed, 04 Apr 2018 19:13:16 +0000
Message-ID: <24717.c378713326@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-378713326
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't like the idea of pushing more stuff into nix builtins, since `nix`, in practice, is the slowest thing to update on many systems and I'd like to be able to patch `buildEnv` at will (e.g. I have a pending feature branch that adds some awesome stuff there and I would like too keep that freedom to patch it without waiting two years for `nix` to update). But `buildEnv` in bash/C would be nice, yes.
