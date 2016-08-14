From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Darwin misc. fixes
Date: Sun, 14 Aug 2016 19:08:58 +0000
Message-ID: <17685.c239690504@nixpkgs.nixlore.dev>
In-Reply-To: <17685@nixpkgs.nixlore.dev>
References: <17685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17685#issuecomment-239690504
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer do any of these cause a mass [darwin] rebuild? What's a sensible way to test these changes? I'd like to merge wholesale but am not sure how to be responsible about it.

@vcunat I think `jemalloc` is good again, as of https://github.com/NixOS/nixpkgs/commit/1f0df5f21fa038eb27e1a02ed47141d2d6fa214f. That was half of what was wrong with `mariadb`, and I fixed the rest in https://github.com/NixOS/nixpkgs/commit/ccd16f87d545448ad8c3b5037d191d1994226a67.
