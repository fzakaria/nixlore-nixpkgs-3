From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we get rid of qt4?
Date: Sun, 16 Sep 2018 15:10:08 +0000
Message-ID: <46719.c421780140@nixpkgs.nixlore.dev>
In-Reply-To: <46719@nixpkgs.nixlore.dev>
References: <46719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46719#issuecomment-421780140
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @orivej, removing `qt4` entirely will be quite hard.

I looked into most of the packages in #33248 some months ago and a lot of them are still used and maintained, but don't provide (or actively work on) QT5 support, so I'm not sure if we want to drop it for `linux` as well.
