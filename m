From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get breaks with "ld: framework not found CoreFoundation"
Date: Tue, 20 Apr 2021 10:16:25 +0000
Message-ID: <80177.c823158628@nixpkgs.nixlore.dev>
In-Reply-To: <80177@nixpkgs.nixlore.dev>
References: <80177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80177#issuecomment-823158628
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe thefloweringash has made these changes in #105026.
Nixpkgs does provide `darwin.CF` which is the [swift-corelibs-foundation](https://github.com/apple/swift-corelibs-foundation) implementation of CoreFoundation.
