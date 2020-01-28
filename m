From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Tue, 28 Jan 2020 18:04:34 +0000
Message-ID: <78628.c579379386@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-579379386
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: upstream and packages on other distros now use the "knot-resolver" name on more places, e.g. `/var/cache/knot-resolver/` instead of `/var/cache/kresd/`, user/group name and `/etc/knot-resolver/`.  The cost/benefit ratio of doing such changes didn't seem very favorable to me, so I didn't touch those &ndash; at least for now.  _Well, moving `/etc/` stuff is easy on NixOS, but users can't edit it anyway and they might not have motivation to even read from there, so it's perhaps unimportant._
