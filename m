From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix issue #23794
Date: Sun, 12 Mar 2017 17:05:15 +0000
Message-ID: <23795.c285958355@nixpkgs.nixlore.dev>
In-Reply-To: <23795@nixpkgs.nixlore.dev>
References: <23795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23795#issuecomment-285958355
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why `llvm-general-darwin` is not just defined as a `let` binding local to the override for `llvm-general`?
