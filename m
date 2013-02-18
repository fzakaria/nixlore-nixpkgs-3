From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update openssl to 1.0.0k (security fix)
Date: Mon, 18 Feb 2013 13:55:22 +0000
Message-ID: <317.c13722803@nixpkgs.nixlore.dev>
In-Reply-To: <317@nixpkgs.nixlore.dev>
References: <317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317#issuecomment-13722803
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL is very central to Nixpkgs. If we update this package, we'll end up re-building a lot of stuff. Now, we have an update to OpenSSL 1.0.1 in `stdenv-updates`. What is the timeframe for merging that branch? If we'd merge stdenv-updates, like, soon'ish, then we could skip this minor update, IMHO. @edolstra?
