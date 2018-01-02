From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Tue, 02 Jan 2018 12:10:45 +0000
Message-ID: <29688.c354754216@nixpkgs.nixlore.dev>
In-Reply-To: <29688@nixpkgs.nixlore.dev>
References: <29688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29688#issuecomment-354754216
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just fixed a couple of issues that were preventing GHC from bootstrapping on both ARM platforms. I'm now kicking off `armv7l-linux` and `x86_64-linux` builds using `ghc821Binary` as the bootstrap compiler. If that goes well I'll test `aarch64-linux` and submit a PR.
