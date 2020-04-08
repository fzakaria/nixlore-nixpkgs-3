From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Wed, 08 Apr 2020 15:39:46 +0000
Message-ID: <77762.c611032388@nixpkgs.nixlore.dev>
In-Reply-To: <77762@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#issuecomment-611032388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So while working on the comments I also rebased it to master and noticed that something was not quite right. It turns libtorrentRasterbar was already updated in #83414, and deluge 1.3.15 continues to build fine with the new version. This is a surprise to me, but well, let's leave it that way then.
