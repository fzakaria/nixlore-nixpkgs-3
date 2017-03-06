From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services definitions on OS X
Date: Mon, 06 Mar 2017 11:34:48 +0000
Message-ID: <21252.c284372724@nixpkgs.nixlore.dev>
In-Reply-To: <21252@nixpkgs.nixlore.dev>
References: <21252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21252#issuecomment-284372724
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be bias, but I'm not sure how useful a plist output is in practice since there's no way to customise it. Using the module system makes more sense to me and has some nice advantages like type checking and nice descriptions for all of the [launchd options](https://github.com/LnL7/nix-darwin/blob/master/modules/launchd/launchd.nix).
