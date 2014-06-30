From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: Use systemd timer instead of cron
Date: Mon, 30 Jun 2014 09:19:24 +0000
Message-ID: <2758.c47510888@nixpkgs.nixlore.dev>
In-Reply-To: <2758@nixpkgs.nixlore.dev>
References: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758#issuecomment-47510888
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean with cron being more versatile? Systemd timers allow you to specify something like `Wed,Thu,Fri 19:00:00`.
