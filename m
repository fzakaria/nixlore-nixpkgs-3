From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.8.1 -> 1.7.9
Date: Sun, 17 Dec 2017 20:47:13 +0000
Message-ID: <32768.c352284285@nixpkgs.nixlore.dev>
In-Reply-To: <32768@nixpkgs.nixlore.dev>
References: <32768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32768#issuecomment-352284285
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request follows the upstream. v1.7.9 is the latest stable version, v1.8.1 is beta. I don't believe that pre-release versions should be packaged by default.

Rambox is just an HTML page and some JavaScript. It's a highly sandboxed environment, and if anything breaks to the point of a failed assert in such environment, release is probably buggy.
