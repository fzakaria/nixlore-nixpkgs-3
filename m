From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: introduce and use `dontRecurseIntoAttrs`
Date: Thu, 21 Feb 2019 01:33:19 +0000
Message-ID: <56105.c465825352@nixpkgs.nixlore.dev>
In-Reply-To: <56105@nixpkgs.nixlore.dev>
References: <56105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56105#issuecomment-465825352
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 yep, either I missed it before or it was added in-between, done.

@samueldr done? Yes, with `recurseIntoAttrsMaybe` the idea is exactly as you say (not to count version specific things multiple times), but this PR doesn't have that.
