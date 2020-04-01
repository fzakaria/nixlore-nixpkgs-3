From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Wed, 01 Apr 2020 23:25:10 +0000
Message-ID: <84043.c607538043@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-607538043
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.... I actually can't either (on NixOS 20.03). This **may** be related to the fact that @neilmayhew is on 19.09 (which actively uses glibc-2.27).

@neilmayhew at which git-rev of nixpkgs did you run `ldd $(nix-build --no-out-link -A glibc)/lib/libpthread-2.30.so`?

However, it's getting late... unless someone's faster, I can take a look at this tomorrow :)
