From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace stdenv.mkDerivation with mkDerivation from an overlay for qt
Date: Sun, 25 Aug 2019 21:51:10 +0000
Message-ID: <67370.c524667241@nixpkgs.nixlore.dev>
In-Reply-To: <67370@nixpkgs.nixlore.dev>
References: <67370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67370#issuecomment-524667241
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try replacing `stdenv`: `ckb-next.override { stdenv.mkDerivation = ... ; }`

Is there any reason you don't wish to just make the necessary change in your fork? You'll need to to push the changes upstream anyway.
