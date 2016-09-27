From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Tue, 27 Sep 2016 03:20:22 +0000
Message-ID: <14404.c249756380@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-249756380
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the difference is.  It looks like it's deep in building a bunch of haskell stuff, which makes me think it's not pulling binary packages properly.

Perhaps I messed up the rebase, or the base revision doesn't have cached binaries?  Might be worth rebasing again on upstream latest.
