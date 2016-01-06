From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: change python version detection
Date: Wed, 06 Jan 2016 20:42:36 +0000
Message-ID: <8125.c169455412@nixpkgs.nixlore.dev>
In-Reply-To: <8125@nixpkgs.nixlore.dev>
References: <8125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8125#issuecomment-169455412
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

places a 3 if `python ? isPy3` returns true, otherwise leaves it blank. It then does the opposite for the `--disable` flag (at least in darwin).
