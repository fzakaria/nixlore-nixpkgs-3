From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.2.2 -> 6.3.0
Date: Fri, 15 Jul 2016 08:21:04 +0000
Message-ID: <16975.c232891707@nixpkgs.nixlore.dev>
In-Reply-To: <16975@nixpkgs.nixlore.dev>
References: <16975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16975#issuecomment-232891707
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there are still some problems left with this - Maybe the inspector needs to be disabled in general. I have no idea why, but when it is enabled it ignores the `--shared` configure options and builds `openssl` and `libuv` from `./deps` -- maybe @LnL7 or @svanderburg have an idea?
