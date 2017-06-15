From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting timezone via timedatectl
Date: Thu, 15 Jun 2017 19:36:13 +0000
Message-ID: <26469.c308844583@nixpkgs.nixlore.dev>
In-Reply-To: <26469@nixpkgs.nixlore.dev>
References: <26469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26469#issuecomment-308844583
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#26608 should resolve this issue in the stricter sense. Not sure how networkd and gnome's stuff work, but I'd assume that networkd uses the timedate D-Bus interface as well, given that it's a systemd project, and I'd hope that Gnome does too, given how it usually integrates nicely with systemd.
