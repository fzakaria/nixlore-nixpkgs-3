From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Thu, 06 Sep 2018 11:15:48 +0000
Message-ID: <30742.c419057231@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-419057231
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, *cargo-vendor* has a flag (`--no-merge-sources`) now which solves the root problem. If `buildRustPackage` gets adapted, crates like *spotifyd* should work.
