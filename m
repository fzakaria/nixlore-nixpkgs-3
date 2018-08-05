From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cquery: stuck in an old version because of macOS 10.12 requirement
Date: Sun, 05 Aug 2018 21:36:20 +0000
Message-ID: <44486.c410549846@nixpkgs.nixlore.dev>
In-Reply-To: <44486@nixpkgs.nixlore.dev>
References: <44486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44486#issuecomment-410549846
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this problem. I wanted to wait till cquery-project/cquery#643 is merged.

You can try setting `CMAKE_OSX_DEPLOYMENT_TARGET=10.12` if it's urgent, but beware that the wrapper is currently broken and needs a fix as well.

It'll be a few days before I'll get around to fixing this.
