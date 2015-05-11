From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs-base and ghcjs-prim versions seem inconsistent
Date: Mon, 11 May 2015 04:42:22 +0000
Message-ID: <7768.c100764265@nixpkgs.nixlore.dev>
In-Reply-To: <7768@nixpkgs.nixlore.dev>
References: <7768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7768#issuecomment-100764265
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to `===` being not reflexive (e.g. `NaN === null`), @luite has decided to discard the Eq instance. He did, however, accept a patch to introduce the missing `eqRef` definition.
