From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Wed, 10 Jan 2018 22:31:26 +0000
Message-ID: <1434.c356759488@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-356759488
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor in context of Nix builds, sandbox builds can mount Nix-built Bash package's `bin/sh` to `/bin/sh`
