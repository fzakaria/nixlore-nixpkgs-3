From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Fri, 05 Aug 2016 18:58:08 +0000
Message-ID: <15373.c237934585@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-237934585
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you verify if the cron service is running? (`systemctl status cron`)
