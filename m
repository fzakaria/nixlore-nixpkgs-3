From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add module to support it as default shell
Date: Fri, 25 Dec 2015 05:04:36 +0000
Message-ID: <11945.c167193351@nixpkgs.nixlore.dev>
In-Reply-To: <11945@nixpkgs.nixlore.dev>
References: <11945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11945#issuecomment-167193351
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `builtin` command, so I will look into using that instead of dropping the `status` alias. Also, I'm getting a `expr command not defined` when I log in via Linux ttyX, which is really weird. SSH works fine however.
