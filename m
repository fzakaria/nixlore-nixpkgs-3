From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Sat, 24 Aug 2019 21:46:59 +0000
Message-ID: <67226.c524583119@nixpkgs.nixlore.dev>
In-Reply-To: <67226@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#issuecomment-524583119
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Darn, maybe this is even more fragile than I had expected. I’m curious: are you able to build the `macvim` derivation on your machine? I believe I’m using the same trick as that formula, where we’re cheating and copying `/usr/bin/xcodebuild` into the Nix build environment. But if you don’t have Xcode installed then this won’t work at all.
