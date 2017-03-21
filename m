From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Tue, 21 Mar 2017 13:39:39 +0000
Message-ID: <24002.c288080656@nixpkgs.nixlore.dev>
In-Reply-To: <24002@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#issuecomment-288080656
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qt version issue was resolved - the following seems to be odd:
```
builder for ‘/nix/store/4hz579lfl90ja8kyq2nvbp2rahvcx68f-nixpkgs-tarball-17.09pre1234.abcdef.drv’ failed with exit code 137

error: build of ‘/nix/store/4hz579lfl90ja8kyq2nvbp2rahvcx68f-nixpkgs-tarball-17.09pre1234.abcdef.drv’ failed

The command "./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable" exited with 100.
```
