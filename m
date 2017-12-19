From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Tue, 19 Dec 2017 00:09:04 +0000
Message-ID: <29396.c352598188@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-352598188
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two perl packages,`perlPackages.EncodeDetect` and `perlPackages.ExtUtilsCppGuess`, fail to build with `ld: cannot find -lstdc++`. They are needed for `spamassassin` and `slic3r`. @Ericson2314 agreed to try to fix them.

It seems that `lispPackages.cl-fuse` may not be fixed before the merge to master. /cc @7c6f434c
