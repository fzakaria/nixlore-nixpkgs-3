From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 08:05:55 +0000
Message-ID: <18985.c249794879@nixpkgs.nixlore.dev>
In-Reply-To: <18985@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#issuecomment-249794879
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial version of #17273 was almost  the same as this PR (sans separate patch file). And the main disadvantage of that approach is the need to rebuild the whole emacs just to get sources (as you can't use prebuilt package from binary cache).  But it doesn't matter for me, as I'm always rebuilding my emacs with different options. So if this PR is accepted, then #17273 should be reverted.
