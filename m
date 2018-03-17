From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spass: make gcc dependency explicit
Date: Sat, 17 Mar 2018 12:55:26 +0000
Message-ID: <37165.r104765569@nixpkgs.nixlore.dev>
In-Reply-To: <37165@nixpkgs.nixlore.dev>
References: <37165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37165#pullrequestreview-104765569
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you to make the build o use $CC/cc instead of gcc, actually using gcc is almost never necessary.
