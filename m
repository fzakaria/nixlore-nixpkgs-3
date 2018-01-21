From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: init at 58.0.3029.110-1
Date: Sun, 21 Jan 2018 23:28:40 +0000
Message-ID: <30916.c359291371@nixpkgs.nixlore.dev>
In-Reply-To: <30916@nixpkgs.nixlore.dev>
References: <30916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30916#issuecomment-359291371
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try to minimize copy-pasting, by either
a) modifying the regular chromium package, to accept an `enableUngoogled` flag, or
b) creating a separate package, by using `overrideDerivation` on regular chromium

if you copy-paste the whole chromium derivation as a starting point, please do so in a separate commit, so that changes can be picked out later.
