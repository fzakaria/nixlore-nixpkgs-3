From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler app: add support for man pages
Date: Sat, 17 Feb 2018 10:02:04 +0000
Message-ID: <34548.c366430687@nixpkgs.nixlore.dev>
In-Reply-To: <34548@nixpkgs.nixlore.dev>
References: <34548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34548#issuecomment-366430687
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we're using this for out-of-tree package and the only other application in nixpkgs is `bcat` which uses different directory structure. Need to play with this and try to make it a bit more generic if possible.
