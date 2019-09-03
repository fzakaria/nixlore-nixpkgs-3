From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Tue, 03 Sep 2019 17:55:34 +0000
Message-ID: <67809.c527569022@nixpkgs.nixlore.dev>
In-Reply-To: <67809@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#issuecomment-527569022
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you split this PR into two/three/n commits, the implementation changes first and then any renaming/refactoring afterwards?

This is just a block of stuff and it’s very hard to see what is renaming, what is actual changes to the logic and what is reformatting/reflowing of the code.
