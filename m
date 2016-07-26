From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: preserve overrideScope on override
Date: Tue, 26 Jul 2016 08:32:01 +0000
Message-ID: <9336.c235197566@nixpkgs.nixlore.dev>
In-Reply-To: <9336@nixpkgs.nixlore.dev>
References: <9336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9336#issuecomment-235197566
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to do with this patch. It does a problem we have (albeit not an urgent one), so we want to merge, I suppose. On the other hand, the patch duplicates code that we probably don't want to duplicate. Instead, the proper implementation of `callPackageWith` should be refactord/extended. Doing that is a bit of an effort, though, and I don't see anyone who's willing to dedicate that effort right now. So it seems like we're stuck.
