From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Mon, 24 Jun 2019 08:36:45 +0000
Message-ID: <63532.c504914982@nixpkgs.nixlore.dev>
In-Reply-To: <63532@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#issuecomment-504914982
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we run all tests? I see the `hello_test` function, but not sure if that's everything we could/should do…

We can do better, for sure.

The point of this PR was to fix the bazel currently included in nixpkgs. I did the upgrade to bazel 0.27 at the same time because I see no point duplicating effort here. There is a lot of other stuffs we can do to get a perfect bazel nix derivation, but I think that's not the priority now considering that the bazel which is currently provided by nixpkgs is broken.
