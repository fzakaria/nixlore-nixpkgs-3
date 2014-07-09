From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Wed, 09 Jul 2014 07:25:55 +0000
Message-ID: <2865.c48437937@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48437937
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the user logs have acls so the user can read them. The system
logs use plain group permissions.
So on zfs you need acls to read your own log files only.
