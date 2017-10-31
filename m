From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Tue, 31 Oct 2017 07:17:38 +0000
Message-ID: <29688.c340679852@nixpkgs.nixlore.dev>
In-Reply-To: <29688@nixpkgs.nixlore.dev>
References: <29688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29688#issuecomment-340679852
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Why not take this PR a step further, and use the binary snapshots you've added to bootstrap the non-binary GHC derivations? (See #19926) You've already done the hard part!
