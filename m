From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 02 Sep 2019 07:06:16 +0000
Message-ID: <60219.c527028843@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-527028843
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to come up with an alternative. We could use `systemd.tmpfiles` for example to manage the directory instead of `StateDirectory`.  What is important is that we have the behaviour without depending on the deprecated `PermissionStartOnly` behaviour of systemd.  however I don't personally have time to work on this at least the coming two weeks.  But I'm happy to review the PR that reintroduces that option. I would poke @aanderse for advice if he has time.
