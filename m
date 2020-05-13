From: "ekpdt" <ekpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cortextool: init at version 0.1.4
Date: Wed, 13 May 2020 18:17:46 +0000
Message-ID: <87627.c628162312@nixpkgs.nixlore.dev>
In-Reply-To: <87627@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627#issuecomment-628162312
X-GitHub-Login: ekpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project uses `-mod=vendor` in conjunction with `go build`, not `go mod`. See https://github.com/grafana/cortextool/blob/master/Makefile
It's a bit beyond me at the moment to figure out how (or even if) to shim this into the `buildGoModule` machinery.
