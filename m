From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] man-db: fix sysconfdir prefix
Date: Sun, 01 May 2016 14:25:25 +0000
Message-ID: <15134.c216044739@nixpkgs.nixlore.dev>
In-Reply-To: <15134@nixpkgs.nixlore.dev>
References: <15134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15134#issuecomment-216044739
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think this should be merged because it works better with this change, unless someone can tell me how to "touch /etc/man_db.conf" during the installation because, strangely, it complains about the lack of the man_db.conf, but if the file is empty, it works fine. Meanwhile, I can report this issue upstream, asking them to allow a nonexistent man_db.conf file.

cc @peti
