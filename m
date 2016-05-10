From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start Dropbox due to missing libXert
Date: Tue, 10 May 2016 15:04:55 +0000
Message-ID: <15356.c218186568@nixpkgs.nixlore.dev>
In-Reply-To: <15356@nixpkgs.nixlore.dev>
References: <15356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-218186568
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly cf63f2d cc @ttuegel

I can't reproduce this, but I am running staging. That suggests there's some impurity in the package, I think.

I don't think this commit is at fault; `makeQtWrapper` is really just a wrapper around `makeWrapper`, so the change is totally trivial.
