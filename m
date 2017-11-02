From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol-qt: use libsForQt5.callPackage
Date: Thu, 02 Nov 2017 08:46:23 +0000
Message-ID: <31009.c341354039@nixpkgs.nixlore.dev>
In-Reply-To: <31009@nixpkgs.nixlore.dev>
References: <31009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31009#issuecomment-341354039
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg it seems that it uses the binary cache, so I suppose `libsFоrQt5.callPackage` is equivalent to plain `callPackage`.

I suggest to keep it with `callPackage`, but expose the exact dependencies as arguments (original derivation requires qt5, not qtbase etc.)
