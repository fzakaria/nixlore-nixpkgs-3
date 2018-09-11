From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 6.14.3 -> 6.14.4
Date: Tue, 11 Sep 2018 03:59:01 +0000
Message-ID: <46507.c420138791@nixpkgs.nixlore.dev>
In-Reply-To: <46507@nixpkgs.nixlore.dev>
References: <46507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46507#issuecomment-420138791
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like nodejs 10.10.0 requires a newer version of libuv.
This needs to go through staging because of the massive rebuilds caused by a libuv upgrade.
