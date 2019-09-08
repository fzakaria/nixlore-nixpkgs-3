From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual build fails because of jing-trang blocking channels
Date: Sun, 08 Sep 2019 16:13:00 +0000
Message-ID: <68307.c529217277@nixpkgs.nixlore.dev>
In-Reply-To: <68307@nixpkgs.nixlore.dev>
References: <68307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68307#issuecomment-529217277
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `export CLASSPATH=lib/saxon.jar` at the beginning of `preBuild` fixes it for me, but I have no idea why this was broken by de5e65a.
