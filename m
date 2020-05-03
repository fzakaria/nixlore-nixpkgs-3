From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: fix --with-upstream-urllib3
Date: Sun, 03 May 2020 20:34:45 +0000
Message-ID: <86668.c623177397@nixpkgs.nixlore.dev>
In-Reply-To: <86668@nixpkgs.nixlore.dev>
References: <86668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86668#issuecomment-623177397
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer Any idea about why upstream is broken https://github.com/python-telegram-bot/python-telegram-bot/blob/5898e1fe7a08c0ef5aa4e69af9090a81a2c34af8/setup.py#L22-L30 ?

seeing as that was done 3 years ago, I'm assuming they had some difficulties with urllib3 breaking them. So they decided to vendor it
