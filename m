From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Add enableShared/enableStatic arguments
Date: Wed, 30 Oct 2019 10:38:24 +0000
Message-ID: <72058.c547838161@nixpkgs.nixlore.dev>
In-Reply-To: <72058@nixpkgs.nixlore.dev>
References: <72058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72058#issuecomment-547838161
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity: why would you want to link R packages statically?

Linking the R interpreter library statically would allow to create single binaries that can interpret R scripts. My own end goal for that is to be able to link the Haskell packages `inline-r` and `H` statically for `static-haskell-nix`.
