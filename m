From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Mon, 26 Aug 2019 01:18:53 +0000
Message-ID: <66600.r279363543@nixpkgs.nixlore.dev>
In-Reply-To: <66600@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#pullrequestreview-279363543
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Thanks for deciding to contribute to nixpkgs and adding yourself as a maintainer. Sorry we took a while to get around to reviewing your PR.

I have made some comments I hope you will find helpful. The most important comment is my question about whether the version of `squashfs` we have in nixpkgs is compatible with the patch `sasquatch` provides. If the patch is compatible we could just modify the existing `squashfs` package to make a new `sasquatch` variant of it, and save yourself a fair bit of work. Let me know.

Please let me know if you have any questions.
