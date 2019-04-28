From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp error: Error getting friendlyname.
Date: Sun, 28 Apr 2019 19:06:50 +0000
Message-ID: <60384.c487406847@nixpkgs.nixlore.dev>
In-Reply-To: <60384@nixpkgs.nixlore.dev>
References: <60384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60384#issuecomment-487406847
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If so that sounds like a pretty dangerous issue.
> 
> why dangerous? i think since they are broken, it's not a big deal that i can't copy them. but i think it should be possible in general to copy even broken files

Oh now I understand. I was under the assumption that because you tried to copy them and it failed that it resulted in some sort of corruption.
Can confirm that video files of the same file format that aren't corrupted can by copied?

Also, to find out if it's actually an issue in `libmtp` or really with like `Pantheon Files` and `gvfs` can you try to do the same operation but only with `libmtp` cli?

##### I think the https://wiki.archlinux.org/index.php/Media_Transfer_Protocol section `libmtp` should be helpful
