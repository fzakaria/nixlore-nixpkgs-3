From: "mensinda" <mensinda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Tue, 28 Apr 2020 18:30:29 +0000
Message-ID: <86159.c620780672@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-620780672
X-GitHub-Login: mensinda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `BOOST_INCLUDEDIR` and `BOOST_LIBRARYDIR` works, only `BOOST_ROOT` requires everything to be in a common root dir.
