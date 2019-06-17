From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9 -> 1.14.0
Date: Mon, 17 Jun 2019 10:45:11 +0000
Message-ID: <63208.r250421171@nixpkgs.nixlore.dev>
In-Reply-To: <63208@nixpkgs.nixlore.dev>
References: <63208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63208#pullrequestreview-250421171
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’m not extremely excited about having to maintain multiple versions of bazel.

Can you please put the renaming file action into a separate commit, so that I can see the differences in `generic.nix`?
