From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Mon, 01 May 2017 12:56:23 +0000
Message-ID: <24697.c298329490@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-298329490
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, what should we do to fix this? Patch out those paths, or maybe set sysroot as you suggest?

@dtzWill From my perspective both seem OK, patching it out or using flags; whichever is easier / more reliable / more maintainable.
