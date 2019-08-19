From: "mirh" <mirh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Mon, 19 Aug 2019 11:16:38 +0000
Message-ID: <54707.c522525527@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-522525527
X-GitHub-Login: mirh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why can't you just have some variable/setting to use a disk folder rather than tmpfs?
It seems stupid to kill building in these situations, as if somehow using the latter wasn't simply out of habit.
