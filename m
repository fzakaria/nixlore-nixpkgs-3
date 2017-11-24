From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Fri, 24 Nov 2017 20:02:37 +0000
Message-ID: <15373.c346890142@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-346890142
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for the feedback.
I can confirm, that adding the user fixes the issue.

What still seems to be an issue is adding the correct path for requiered packages in system cron jobs.
It is a possibility to use systemd.timers instead.

Thank you for resolving the issue.
