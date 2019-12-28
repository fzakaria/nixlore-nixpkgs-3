From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: mark `units` option as internal
Date: Sat, 28 Dec 2019 15:39:59 +0000
Message-ID: <74624.c569426738@nixpkgs.nixlore.dev>
In-Reply-To: <74624@nixpkgs.nixlore.dev>
References: <74624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74624#issuecomment-569426738
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we do the same for systemd units?

IIRC no. While I'm not sure if that option should be declared as internal as it exists for a long time, I've seen people who are new to networkd getting confused by the `units` option in the networkd module.
