From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 23:02:57 +0000
Message-ID: <45058.c413366437@nixpkgs.nixlore.dev>
In-Reply-To: <45058@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#issuecomment-413366437
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments addressed. I put back the test that the target directory be writable in the fragments. I also fixed a mistake with the `menus` and `menus/applications-merged` directories - those should have been under `/etc/xdg`.
