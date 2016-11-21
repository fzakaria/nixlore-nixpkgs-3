From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: added dirty scheduler support
Date: Mon, 21 Nov 2016 17:30:04 +0000
Message-ID: <20610.c262007863@nixpkgs.nixlore.dev>
In-Reply-To: <20610@nixpkgs.nixlore.dev>
References: <20610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20610#issuecomment-262007863
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 , this shouldn't cause any rebuilds. @binarin , they are not. For this, I've opened up two other pull requests: one for [R17](https://github.com/NixOS/nixpkgs/pull/20611), and one for [R19](https://github.com/NixOS/nixpkgs/pull/20612). The dirty schedulers were introduced in R17
