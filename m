From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup: Backup job might break due to garbage collection
Date: Sun, 24 Sep 2017 14:59:19 +0000
Message-ID: <29031.c331715511@nixpkgs.nixlore.dev>
In-Reply-To: <29031@nixpkgs.nixlore.dev>
References: <29031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29031#issuecomment-331715511
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually did not even know cron was in use on that system before the mail with the error :p . So if that ended up in the wrong file it must have been due to something nix related.

I can no longer reproduce the issue as I already migrated that system to a systemd-timer based backup job.
