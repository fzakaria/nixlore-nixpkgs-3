From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-hs: fix build
Date: Sun, 26 Aug 2018 18:46:18 +0000
Message-ID: <45633.c416059929@nixpkgs.nixlore.dev>
In-Reply-To: <45633@nixpkgs.nixlore.dev>
References: <45633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45633#issuecomment-416059929
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to using pkgconfig as jtojnar suggested, that really works better. Also upstreamed use of pkgconfig in said pr https://github.com/ashutoshrishi/hunspell-hs/pull/3
