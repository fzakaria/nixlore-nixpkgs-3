From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: enable structuredAttrs by default
Date: Fri, 25 Dec 2026 23:17:55 +0000
Message-ID: <580477.c8078842773@nixpkgs.nixlore.dev>
In-Reply-To: <580477@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477#issuecomment-8078842773
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225231755.ivPN1bKL52mKVsj0YCFbDUJsdkOCQf50wWPICYJNX9g@z>

Here's the compiled list(s).

I also want to thank @ethancedwards8, who merged a lot of the PRs recently, including some since yesterday. This list would have been almost twice as long otherwise.

### Needs to merge

- https://github.com/NixOS/nixpkgs/pull/606552
- https://github.com/NixOS/nixpkgs/pull/606564
- https://github.com/NixOS/nixpkgs/pull/606561
- https://github.com/NixOS/nixpkgs/pull/606563

### Would like to merge or review

These are all unreproducible packages with diffs too large to properly review. For none of them I see a reason in the package definition why they should break, but a second pair of eyes and/or maintainer testing would be appreciated.

- https://github.com/NixOS/nixpkgs/pull/605819
- https://github.com/NixOS/nixpkgs/pull/605822
- https://github.com/NixOS/nixpkgs/pull/605823
- https://github.com/NixOS/nixpkgs/pull/605951
- https://github.com/NixOS/nixpkgs/pull/606162
- https://github.com/NixOS/nixpkgs/pull/606165
- https://github.com/NixOS/nixpkgs/pull/606166
- https://github.com/NixOS/nixpkgs/pull/606167
- https://github.com/NixOS/nixpkgs/pull/606170
- https://github.com/NixOS/nixpkgs/pull/606171
- https://github.com/NixOS/nixpkgs/pull/606174
- https://github.com/NixOS/nixpkgs/pull/606589

### Trivial, not really needed (listed for completeness)

Whether or not they merge is not really relevant. If this PR lands first I will close them.

- https://github.com/NixOS/nixpkgs/pull/582289 (interesting beyond structuredAttrs)
- https://github.com/NixOS/nixpkgs/pull/605266 (trivial for go only, won't close)
- https://github.com/NixOS/nixpkgs/pull/583226
- https://github.com/NixOS/nixpkgs/pull/583249
- https://github.com/NixOS/nixpkgs/pull/583283
- https://github.com/NixOS/nixpkgs/pull/583295
- https://github.com/NixOS/nixpkgs/pull/594796
- https://github.com/NixOS/nixpkgs/pull/594804
- https://github.com/NixOS/nixpkgs/pull/603371
- https://github.com/NixOS/nixpkgs/pull/605264
- https://github.com/NixOS/nixpkgs/pull/605964
- https://github.com/NixOS/nixpkgs/pull/580905
