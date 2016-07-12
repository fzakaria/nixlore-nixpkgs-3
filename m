From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Tue, 12 Jul 2016 09:45:11 +0000
Message-ID: <15906.c231990817@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-231990817
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, that's not a good idea, because it would prevent nginx from being restarted ever. So upgrading wouldn't work anymore.

Speaking of nginx, it has zero-downtime upgrade schema http://nginx.org/en/docs/control.html#upgrade
