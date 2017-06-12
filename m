From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Mon, 12 Jun 2017 17:39:40 +0000
Message-ID: <26021.c307862204@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-307862204
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 https://github.com/NixOS/nixpkgs/pull/26021/commits/f851fbace46c5f08d0382680135dcd66aaee57e8 is what I came up with for `isUnix`.  If I made all the patterns lists, then `matchAnyAttrs` might make sense in `attrsets.nix`, but I left it local for now.

I didn't completely remove kernel families, because there is at least a conceivable use for them, but I can do that if you'd prefer.
