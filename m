From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions.system-monitor: fix this package and upgrade to v33
Date: Wed, 07 Mar 2018 21:33:39 +0000
Message-ID: <36410.c371292688@nixpkgs.nixlore.dev>
In-Reply-To: <36410@nixpkgs.nixlore.dev>
References: <36410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36410#issuecomment-371292688
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how safe it is wrt conflicts (e.g one extension adds `libfoo-X.Y.A` and other adds `libfoo-X.Y.B`). [Apparently](https://developer.gnome.org/gi/stable/GIRepository.html#g-irepository-get-default), there is only one GI repository per process. Maybe try testing it.
