From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 14:21:10 +0000
Message-ID: <29541.c330555519@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-330555519
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The darwin stdenv uses clang we should do some testing with a clang-5 stdenv before switching the default. Also I'm not sure if it's ideal to switch the default right after a new release since it potentially makes backporting more difficult.

So what you're saying is we should switch the default /before/ the release, right?! :grin:

(or backport the change once it's made)
