From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup: Backup job might break due to garbage collection
Date: Wed, 06 Sep 2017 17:19:26 +0000
Message-ID: <29031.c327553537@nixpkgs.nixlore.dev>
In-Reply-To: <29031@nixpkgs.nixlore.dev>
References: <29031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29031#issuecomment-327553537
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some very quick changes as I needed to fix the backup for one of my hosts, :construction: work in progress can be found at https://github.com/fadenb/nixpkgs/commits/mysqlBackup_systemd_timers

Open issues:
* Broken authentication (#24728) (@florianjacob did you by any chance already start to implement the socket auth?)
