From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jenkins enhancement
Date: Wed, 23 Dec 2015 09:40:48 +0000
Message-ID: <11897.c166847226@nixpkgs.nixlore.dev>
In-Reply-To: <11897@nixpkgs.nixlore.dev>
References: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897#issuecomment-166847226
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be less confusing if `host` was renamed to `listenAddress`? (It's not like host can be _any_ host, just an address on the local machine.)
