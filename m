From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add jython
Date: Sat, 25 Apr 2015 12:06:55 +0000
Message-ID: <7534.c96188459@nixpkgs.nixlore.dev>
In-Reply-To: <7534@nixpkgs.nixlore.dev>
References: <7534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7534#issuecomment-96188459
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it looks ok, but it would be nice to export some of python speciffic stuff, so we could then make jythonPackages:

https://github.com/berdario/nixpkgs/blob/jython/pkgs/development/interpreters/python/3.4/default.nix#L77
