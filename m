From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Mon, 19 Aug 2019 20:41:56 +0000
Message-ID: <65222.c522745555@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#issuecomment-522745555
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin it looks like some tests aren't properly evaluating, if I'm not mistaken:

> The following builds were skipped because they don't evaluate on x86_64-linux: tests.mysql-backup, tests.mysql-replication

Any idea?
