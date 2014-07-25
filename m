From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tmp
Date: Fri, 25 Jul 2014 18:14:51 +0000
Message-ID: <3375.c50185005@nixpkgs.nixlore.dev>
In-Reply-To: <3375@nixpkgs.nixlore.dev>
References: <3375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3375#issuecomment-50185005
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke the /tmp stuff and EmergencyMode out of systemd.nix, I took them both out so I could make an 'additionalUpstreamSystemUnits' option so I could link additional units into /etc/systemd/system before it gets locked down.

I'm not sure that was the best way to do it; if this is a good time to break down systemd.nix some more I can do that too.
