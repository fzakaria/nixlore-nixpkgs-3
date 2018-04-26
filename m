From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv doesn't propagate packages like pip
Date: Thu, 26 Apr 2018 18:13:08 +0000
Message-ID: <33713.c384738007@nixpkgs.nixlore.dev>
In-Reply-To: <33713@nixpkgs.nixlore.dev>
References: <33713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33713#issuecomment-384738007
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g I don't think I got that error! Anyway, I figured out how to make pipenv install wheels instead of building from source, which solved all my problems and also makes installing packages much faster.
I wrote a blog post on how to do this: https://sid-kap.github.io/posts/2018-03-08-nix-pipenv.html.
