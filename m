From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Wed, 01 Jun 2016 20:22:03 +0000
Message-ID: <15906.c223112874@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-223112874
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar That would be a good option for self-contained configurations, but what if the configuration refers to `/var/` for example? Will that still work?
