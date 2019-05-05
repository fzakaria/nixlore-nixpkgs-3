From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: network-online --wants--> NetworkManager-wait-online
Date: Sun, 05 May 2019 19:59:47 +0000
Message-ID: <60954.c489458460@nixpkgs.nixlore.dev>
In-Reply-To: <60954@nixpkgs.nixlore.dev>
References: <60954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60954#issuecomment-489458460
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel backporting should be fine, considering this is a *bugfix*, unless it is expected that adding this dependency could break setups.

I'm not familiar enough with systemd to say for sure if this could cause issues for dependency chains. Though from what I know it feels alright.
