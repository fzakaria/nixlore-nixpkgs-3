From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New `environment.memoryAllocator.provider` does not apply to daemons
Date: Thu, 30 May 2019 02:59:26 +0000
Message-ID: <62236.c497183568@nixpkgs.nixlore.dev>
In-Reply-To: <62236@nixpkgs.nixlore.dev>
References: <62236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62236#issuecomment-497183568
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested it yet, but I *think* this can be done fairly easily by injecting the LD_PRELOAD through /etc/systemd/system.conf (`systemd.extraConfig`). I'll give it a shot on my system and report back.
