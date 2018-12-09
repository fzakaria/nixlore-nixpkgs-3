From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] giac: 1.4.9 -> 1.5.0
Date: Sun, 09 Dec 2018 22:23:50 +0000
Message-ID: <51786.c445577600@nixpkgs.nixlore.dev>
In-Reply-To: <51786@nixpkgs.nixlore.dev>
References: <51786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51786#issuecomment-445577600
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments addressed.
About optional dependencies, you just have to override them to null if you want to get rid of them.
The configure script will detect their absence and do without, even if `--enable-foo` is present.
