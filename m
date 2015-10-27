From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: added darwin frameworks for stack and halive
Date: Tue, 27 Oct 2015 10:48:26 +0000
Message-ID: <10605.c151453954@nixpkgs.nixlore.dev>
In-Reply-To: <10605@nixpkgs.nixlore.dev>
References: <10605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10605#issuecomment-151453954
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What bothers me is that http://hackage.haskell.org/package/stack-0.1.6.0/stack.cabal never mentions `Cocoa`, and I'd like to understand why it is required anyways during linktime.
