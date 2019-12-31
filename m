From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarify error message of 'assigning to top-level attribute'
Date: Tue, 31 Dec 2019 10:22:35 +0000
Message-ID: <76702.c569904360@nixpkgs.nixlore.dev>
In-Reply-To: <76702@nixpkgs.nixlore.dev>
References: <76702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76702#issuecomment-569904360
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I ran into this when I added `config.allowUnfreePredicate` to my /etc/nixos/configuration.nix - in that case it should have been `nixpkgs.config.allowUnfreePrecidate`. This adapted message is still a bit confusing, but seemed like an improvement. I'm still a bit of a nixos newbie, so perhaps there is an even better way to express this, but at least I wanted to propose an improvement before I lose my "beginners' mind" :)
