From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 01:01:13 +0000
Message-ID: <50212.c438497829@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438497829
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamcofborg build pkgsCross.aarch64-multiplatform.talloc pkgsCross.mingwW64.talloc pkgsCross.powernv.talloc tests.cross.aarch64-multiplatform tests.cross.mingwW64 tests.cross.musl64 tests.cross.fuloongminipc
