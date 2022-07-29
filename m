From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Darwin support for Swift
Date: Fri, 29 Jul 2022 20:04:56 +0000
Message-ID: <37473.c1199906045@nixpkgs.nixlore.dev>
In-Reply-To: <37473@nixpkgs.nixlore.dev>
References: <37473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37473#issuecomment-1199906045
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stephank are you aware of https://opencollective.com/nix-macos?

I wasn't! Will look into it.

> Also make sure you're not being blocked by our ancient SDK. An optional binary version of SDK11 was merged not too long ago.

Yes, it already depends on that, because Swift needs at least 10.15. I started working the day after it was merged. 🙂
