From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Thu, 22 Aug 2019 19:11:52 +0000
Message-ID: <67226.c524037987@nixpkgs.nixlore.dev>
In-Reply-To: <67226@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#issuecomment-524037987
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg fails with:

```xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.```

On my mac mini, I get:

```  /nix/store/ffl5ag647lkglhgd2yjdisajn5zzrr78-stdenv-darwin/setup: line 1325: xcodebuild: command not found```.
