From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 20:39:08 +0000
Message-ID: <51109.c445488216@nixpkgs.nixlore.dev>
In-Reply-To: <51109@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#issuecomment-445488216
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  would suggest we change that file to check for `<nixpkgs/lib>` and use that if it does not refer to itself.

@ottidmes, ~I haven't tested the redirection, but~ I think https://github.com/NixOS/nixpkgs/pull/51109/commits/d1451739cad00c89641992ab4514892dfa091a14 implements what you're suggesting. That said, I'm not really sure we should redirect direct imports of `nixpkgs/lib/default.nix`. Can you elaborate on why we would want to do the redirection?
