From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: Use systemd timer instead of cron
Date: Mon, 26 May 2014 12:12:46 +0000
Message-ID: <2758.c44183584@nixpkgs.nixlore.dev>
In-Reply-To: <2758@nixpkgs.nixlore.dev>
References: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758#issuecomment-44183584
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on using systemd timers, but I'm not sure running 24h after the last run is a good idea. People typically want to run updatedb when the system is unlikely to be in use (i.e. at night).
