From: "cablehead" <cablehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gcc on OSX El Capitan
Date: Fri, 13 May 2016 21:24:32 +0000
Message-ID: <14812.c219162949@nixpkgs.nixlore.dev>
In-Reply-To: <14812@nixpkgs.nixlore.dev>
References: <14812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14812#issuecomment-219162949
X-GitHub-Login: cablehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it does look colm is needed, but if I remove gcc as a dependency for colm, ragel does build. When I then run this ragel under dtruss I don't see it `open` any files outside of `/nix/store`. But it does `stat64` a lot of system files. Does that sound normal? I'm really new to nix, obviously :)

I appreciate that this is now off topic for this issue.
