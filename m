From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ahoviewer: 1.4.9 -> 1.5.0; add useUnrar option
Date: Sun, 25 Mar 2018 06:49:21 +0000
Message-ID: <37657.c375949521@nixpkgs.nixlore.dev>
In-Reply-To: <37657@nixpkgs.nixlore.dev>
References: <37657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37657#issuecomment-375949521
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"unrar" is unfree. Can you see if it's possible to get rid of unrar in buildInputs? (try --disable_rar in configureFlags)
