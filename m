From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sat, 16 Jan 2016 20:27:05 +0000
Message-ID: <12410.c172253949@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172253949
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can easily be solved by serializing the intermediate structures in emacs2nix (I highly recommend `safecopy` and/or `acid-state` packages here since they can implement all of that with a couple of lines of code (Template Haskell FTW!) ++ a hopefully trivial merge function).

I can also take another look at `hnix`. When I started `emacs2nix` I wasn't impressed with its pretty-printer, though.
