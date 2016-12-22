From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd: `systemctl stop` hangs
Date: Thu, 22 Dec 2016 13:57:54 +0000
Message-ID: <21357.c268804644@nixpkgs.nixlore.dev>
In-Reply-To: <21357@nixpkgs.nixlore.dev>
References: <21357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21357#issuecomment-268804644
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/issues/21136. As we've switched to `timesyncd` as the default ntp client, I'm unsure whether anybody is working on fixing ntpd.
