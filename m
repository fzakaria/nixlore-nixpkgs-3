From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase to 1.0.33
Date: Thu, 05 Oct 2017 01:50:53 +0000
Message-ID: <30098.c334337198@nixpkgs.nixlore.dev>
In-Reply-To: <30098@nixpkgs.nixlore.dev>
References: <30098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30098#issuecomment-334337198
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carlsverre Since you are interested in keybase. Does the module work for you? It never gets loaded... It needs updating because the command has changed but even then it does not work for me.

I need help :D

I can see the module in `/etc/systemd/user/keybase.service` and it looks fine.
However, `systemctl --user list-units --all` does not list it. (and because of that neither does `systemctl status user@1000.service`).
I have tried giving the module "wantedBy" etc. but no luck.
