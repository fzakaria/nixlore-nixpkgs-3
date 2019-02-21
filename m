From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Thu, 21 Feb 2019 10:01:38 +0000
Message-ID: <44196.c465938006@nixpkgs.nixlore.dev>
In-Reply-To: <44196@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#issuecomment-465938006
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek as I understand it, there are 2 problems here:
1. Increased memory usage during evaluation (hm, how much?)
2. People will start using it, so in case Nixpkgs later decides that @Ericson2314 approach is better, it will be harder to deprecate this

But I'd like to merge this as is. It helps a bit with overrides in overlays.
