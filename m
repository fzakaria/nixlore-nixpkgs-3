From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Sat, 13 Jul 2019 14:47:33 +0000
Message-ID: <63964.c511127614@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-511127614
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just came across https://bugs.archlinux.org/task/63147, to make the kind of backwards-compatibility breakage I'm speaking of more explicit. (Now, at least in nixpkgs we don't rely on the keyservers, so we wouldn't be breaking all NixOS machines -- “just” the scripts that would behave like pacman does)
