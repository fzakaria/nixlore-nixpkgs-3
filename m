From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can no longer build GHC with Musl
Date: Sat, 16 Mar 2019 12:50:45 +0000
Message-ID: <57238.c473527549@nixpkgs.nixlore.dev>
In-Reply-To: <57238@nixpkgs.nixlore.dev>
References: <57238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57238#issuecomment-473527549
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata yes this is intended. I was trying to upgrade an existing project which builds static haskell exes to 19.03 which failed on this step. Just posted the failing derivation to ease reproduction. It should be possible to reproduce by trying to build any haskell executable through the pksMusl attribute (static or dynamic)
