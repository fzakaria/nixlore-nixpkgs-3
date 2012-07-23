From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove helpers from pythonPackages
Date: Mon, 23 Jul 2012 18:11:49 +0000
Message-ID: <69.c7186103@nixpkgs.nixlore.dev>
In-Reply-To: <69@nixpkgs.nixlore.dev>
References: <69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69#issuecomment-7186103
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never occurred to me that this behavior might be desirable. Nix offers other mechanisms to group packages into a single attribute (python-wrapper, buildenv, ...) that are superior, IMHO. Frankly, I'm not convinced trying to remove all helpers from pythonPackage is worthwhile.
