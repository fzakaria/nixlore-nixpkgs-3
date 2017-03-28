From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Haskell dependency when installing a haskellPackage
Date: Tue, 28 Mar 2017 08:53:17 +0000
Message-ID: <24398.c289705708@nixpkgs.nixlore.dev>
In-Reply-To: <24398@nixpkgs.nixlore.dev>
References: <24398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24398#issuecomment-289705708
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has `binary`, of course, but the version we use is far newer than `== 0.7.*`, which is what `msgpack` requires. You should probably contact the author of `msgpack` and ask them to release an update of his package that correctly deals with current versions of `binary`.
