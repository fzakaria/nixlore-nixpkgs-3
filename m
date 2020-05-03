From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tockloader: init at v1.4.0
Date: Sun, 03 May 2020 19:07:49 +0000
Message-ID: <80829.c623163930@nixpkgs.nixlore.dev>
In-Reply-To: <80829@nixpkgs.nixlore.dev>
References: <80829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80829#issuecomment-623163930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried importing the TockLoader class, but couldn't properly adress it. I tried `tockloader.tockloader.TockLoader` (package.file.class).

https://github.com/tock/tockloader/blob/master/tockloader/tockloader.py#L28

So for now I settled for the package import, which isn't very helpful.
