From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs irony doesn't build
Date: Mon, 26 Aug 2019 00:43:41 +0000
Message-ID: <66556.c524678996@nixpkgs.nixlore.dev>
In-Reply-To: <66556@nixpkgs.nixlore.dev>
References: <66556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66556#issuecomment-524678996
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like irony-pkg.el is missing from that .tar file, which is causing the error. But it does show up when I extract it with gnutar!
