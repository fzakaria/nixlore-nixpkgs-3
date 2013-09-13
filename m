From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esniper: fix build on darwin
Date: Fri, 13 Sep 2013 19:40:19 +0000
Message-ID: <934.c24419603@nixpkgs.nixlore.dev>
In-Reply-To: <934@nixpkgs.nixlore.dev>
References: <934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/934#issuecomment-24419603
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the point I was trying to make is that curl has _been_ built with libssh2 already, even before your patch. Unless I misread the expression somehow, it seems like the only difference is that your patch adds libssh to buildInputs, whereas before it used to be passed only throuh the `--with-libssh2` flag.
