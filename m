From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build haskellPackages.mighttpd2 on 16.09 (16.09.741.354fd37)
Date: Tue, 18 Oct 2016 00:23:52 +0000
Message-ID: <19611.c254372582@nixpkgs.nixlore.dev>
In-Reply-To: <19611@nixpkgs.nixlore.dev>
References: <19611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19611#issuecomment-254372582
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I thought this was the `wai-app-file-cgi` ticket. Regardless, that one directly affects this one since it's a dependency of this one. For the same reason, I can build `mighttpd2` in a `cabal` sandbox just fine and can't build one with Nixpkgs.
