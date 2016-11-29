From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell jni package needs cpphs on MacOS
Date: Tue, 29 Nov 2016 19:52:08 +0000
Message-ID: <20800.c263679351@nixpkgs.nixlore.dev>
In-Reply-To: <20800@nixpkgs.nixlore.dev>
References: <20800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20800#issuecomment-263679351
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I used a bunch of individual `--ghc-option` flags instead of `--ghc-options` because I couldn't get the latter to parse correctly. If somebody knows how to do that, I think it would work better.
