From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Wed, 11 May 2016 13:29:11 +0000
Message-ID: <15373.c218459006@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-218459006
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `wall` is a good choice here. Would you mind trying to execute `date >>/tmp/cron-is-alive` instead?
