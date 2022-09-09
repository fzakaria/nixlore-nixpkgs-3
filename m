From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Fri, 09 Sep 2022 12:11:16 +0000
Message-ID: <68489.c1241901335@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1241901335
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale; still happens in 22.05. `journalctl --unit=localtime.service` simply says "Started Timezone Updater Daemon." but never gets anywhere. Running `sudo -u localtimed localtimed` just hangs seemingly forever.
