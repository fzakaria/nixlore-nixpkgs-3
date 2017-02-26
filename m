From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Sun, 26 Feb 2017 19:52:23 +0000
Message-ID: <23221.c282581914@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282581914
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin well but you can switch to a different target after boot, by doing things like `systemctl isolate emergency.target`. `nixos-rebuild switch` would then undo that, but perhaps that's actually what we want here (this is question of what the intended semantics in such a case is)
