From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pyqt5 is broken on master
Date: Tue, 19 Jul 2016 16:45:52 +0000
Message-ID: <17045.c233694063@nixpkgs.nixlore.dev>
In-Reply-To: <17045@nixpkgs.nixlore.dev>
References: <17045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17045#issuecomment-233694063
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be a path?

It is a path relative to `/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/mkspecs`. I reproduced this build locally and found out that directory is not being populated! I will have to investigate further.
