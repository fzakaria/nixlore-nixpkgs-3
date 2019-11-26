From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nixos test containers python port
Date: Tue, 26 Nov 2019 00:02:37 +0000
Message-ID: <74218.r322655132@nixpkgs.nixlore.dev>
In-Reply-To: <74218@nixpkgs.nixlore.dev>
References: <74218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74218#pullrequestreview-322655132
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As all of these are very similar, what do you think about joining the network-related ones into a single `testScript`, and testing each variant in a subtest?
