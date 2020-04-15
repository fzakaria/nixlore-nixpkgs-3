From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Wed, 15 Apr 2020 17:22:46 +0000
Message-ID: <72394.c614171378@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-614171378
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have means to only pull a NixOS unit in if udev has detected a RAID device but still trigger that detection during activation?

Also we might want to setup a default delivery command or setup local mail delivery for cases like these. We actually miss any kind of way of informing the admin if things are going wrong in the background. We only have the systemd journal that users/admins have to scrape through.
