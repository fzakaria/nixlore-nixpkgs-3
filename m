From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Sun, 26 Feb 2017 17:19:25 +0000
Message-ID: <23221.c282571195@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282571195
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion it would be preferable if we could delegate that logic to systemd, so ideally `systemctl start --noblock default.target` would be used. Not sure if it just works in `switch-to-configuration.pl` or some hackery is needed to make it work.
