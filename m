From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Wed, 25 Sep 2019 06:29:58 +0000
Message-ID: <64703.c534874831@nixpkgs.nixlore.dev>
In-Reply-To: <64703@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#issuecomment-534874831
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For grafana we ended up taking the javascript assets from the binary package and only building the go project itself. Might be a viable option here to avoid the dependency hell.
