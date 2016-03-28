From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox service: fix use of deprecated option names
Date: Mon, 28 Mar 2016 03:04:25 +0000
Message-ID: <14176.c202211416@nixpkgs.nixlore.dev>
In-Reply-To: <14176@nixpkgs.nixlore.dev>
References: <14176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14176#issuecomment-202211416
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deprecated option is aliased to the new one, so `services.virtualboxHost.enable = true;` is a valid config. Anyway, if you're happy with this, I don't care enough to hold off on merging this, given the lack of protests from others. The commit message as-is doesn't make any sense to me, but whatever.
