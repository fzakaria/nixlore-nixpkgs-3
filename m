From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygtk: fix broken symlink
Date: Sun, 04 Sep 2016 08:43:31 +0000
Message-ID: <18280.c244590904@nixpkgs.nixlore.dev>
In-Reply-To: <18280@nixpkgs.nixlore.dev>
References: <18280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18280#issuecomment-244590904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely. I have not figured out yet, which commit introduced this change.

_UPDATE_ found out this was because the build of pygobject was changed. So python packages in general should be not affected.
