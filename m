From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Tue, 04 Dec 2018 14:53:16 +0000
Message-ID: <44102.c444127383@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-444127383
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why I split weechat's outputs and wrote the wrapper mechanism in the first place — so you can use plugins of your choice without bloating the closure while still having the binary cache available.
