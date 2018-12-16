From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 4.19
Date: Sun, 16 Dec 2018 15:09:06 +0000
Message-ID: <48828.c447650338@nixpkgs.nixlore.dev>
In-Reply-To: <48828@nixpkgs.nixlore.dev>
References: <48828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48828#issuecomment-447650338
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary mitigation to those who run into that issue, you can use [this NixOS module](https://gist.github.com/aszlig/ed853b2f37321f88b46913f06780e89d) which contains the revert (and fix of the `d_real` function args) of the commit introducing the issue.
