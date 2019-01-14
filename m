From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.zfs.autoScrub.enable renders system unbootable
Date: Mon, 14 Jan 2019 12:51:58 +0000
Message-ID: <53583.c453994436@nixpkgs.nixlore.dev>
In-Reply-To: <53583@nixpkgs.nixlore.dev>
References: <53583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53583#issuecomment-453994436
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `systemd.timer.zfs-scrub.after = ["multi-user.target"];` help?
