From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad service: add .config option
Date: Sun, 12 May 2019 06:48:55 +0000
Message-ID: <51206.c491569950@nixpkgs.nixlore.dev>
In-Reply-To: <51206@nixpkgs.nixlore.dev>
References: <51206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51206#issuecomment-491569950
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the attempt to recompile make sense here?

These warnings are there regardless of this PR. I guess they are there, because there is no ~/.xmonad directory. Maybe they could be fixed, but they don't seem to cause any harm
