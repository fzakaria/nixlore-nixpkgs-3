From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Mon, 29 Oct 2018 15:18:06 +0000
Message-ID: <46760.c433950701@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-433950701
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase and resolve merge conflict. You can also try `enableParallelBuilding = true;` here to speed up the build. Also I think it would make sense to use the same version of `boost` as for `particl-core` (if that works).
