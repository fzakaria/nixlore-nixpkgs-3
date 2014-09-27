From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: Add ffmpeg version 2.3.x for vlc.
Date: Sat, 27 Sep 2014 00:03:56 +0000
Message-ID: <4286.c57034862@nixpkgs.nixlore.dev>
In-Reply-To: <4286@nixpkgs.nixlore.dev>
References: <4286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4286#issuecomment-57034862
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seems that this http://repo.or.cz/w/vlc.git/blobdiff/ee5be2d073f6669f1cc994bfef3de442cc3f80c6..e7fc1ae05d0ed73ad8af1a412ba63dd7677cc04b:/configure.ac is the latest commit to do with libav and it still doesn't support libavcodec 56 ;/ . I hope you can update the VLC package when they do update.
