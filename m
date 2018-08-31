From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Fri, 31 Aug 2018 19:03:27 +0000
Message-ID: <45728.c417761484@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-417761484
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I learned about `weechat_fifo` as an approach to "remotely control" weechat. You could even run a systemd unit during the runtime of `weechat` with new options.

However `--run-command` seems to be a reasonable alternative. Please give me some time to think about this, then we can continue the discussion:)
