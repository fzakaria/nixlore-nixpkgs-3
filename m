From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban module configuration: Fatal: can't open lock file /run/xtables.lock: Read-only file system
Date: Sat, 08 Feb 2020 13:52:23 +0000
Message-ID: <41422.c583738470@nixpkgs.nixlore.dev>
In-Reply-To: <41422@nixpkgs.nixlore.dev>
References: <41422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41422#issuecomment-583738470
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Just add an assertion that `services.fail2ban.enable == networking.firewall.enable`

no ideas how to implement

> * Remove the default jails, as it is possible to use `fail2ban` without `iptables` (e.g. to send mails  or run custom commands)

@CRTified not checked new variant fail2ban service? - #67931
