From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: use prefix-relative libdir
Date: Wed, 04 Dec 2019 01:54:23 +0000
Message-ID: <74961.r326561205@nixpkgs.nixlore.dev>
In-Reply-To: <74961@nixpkgs.nixlore.dev>
References: <74961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74961#pullrequestreview-326561205
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did `cat ./result-dev/lib/pkgconfig/*` and all the files had `libdir=${exec_prefix}/lib`.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
