From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Sun, 23 Apr 2017 11:42:14 +0000
Message-ID: <23382.c296437432@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382#issuecomment-296437432
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I agree that this ought to be controlled by the nixos config option, not the nixpkgs one. If anyone thinks this is an error, feel free to revert.

Edit: actually, i think we should keep both to maximize compatibility with existing configs.
