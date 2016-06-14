From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for haskell ecosystem
Date: Tue, 14 Jun 2016 19:09:01 +0000
Message-ID: <4504.c225985035@nixpkgs.nixlore.dev>
In-Reply-To: <4504@nixpkgs.nixlore.dev>
References: <4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-225985035
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if we do this split, that latter won't be an issue, right? Since having the runtime statically linked vs dynamically shouldn't make a huge difference in runtime deps (and will be much less wasteful if you have multiple binaries)
