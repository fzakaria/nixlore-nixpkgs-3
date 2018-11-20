From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 20 Nov 2018 22:23:58 +0000
Message-ID: <45950.c440450955@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-440450955
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we need to fix gettext's envHook as it wrongly adds the cross compile suffix `_FOR_BUILD` to `GETTEXTDATADIRS`, which unfortunately is a huge rebuild :(
