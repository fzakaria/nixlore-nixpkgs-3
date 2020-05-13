From: "ekpdt" <ekpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cortextool: init at version 0.1.4
Date: Wed, 13 May 2020 17:33:29 +0000
Message-ID: <87627.c628138487@nixpkgs.nixlore.dev>
In-Reply-To: <87627@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627#issuecomment-628138487
X-GitHub-Login: ekpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this package by applying this PR to nixpkgs back when it used go 1.12 (not 1.13 or 1.14). So it looks like the `go.mod` in the upstream sources is incompatible with more recent versions of go.
