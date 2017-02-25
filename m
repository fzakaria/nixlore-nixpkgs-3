From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting services - minimize downtime
Date: Sat, 25 Feb 2017 14:52:04 +0000
Message-ID: <23127.c282488720@nixpkgs.nixlore.dev>
In-Reply-To: <23127@nixpkgs.nixlore.dev>
References: <23127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23127#issuecomment-282488720
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `stopIfChanged` to `false` in the systemd service config to get the second behavior.
