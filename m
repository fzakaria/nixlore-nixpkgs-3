From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release(-lib).nix: optionally allow building unfree packages
Date: Mon, 27 Feb 2017 16:34:49 +0000
Message-ID: <23243.c282773097@nixpkgs.nixlore.dev>
In-Reply-To: <23243@nixpkgs.nixlore.dev>
References: <23243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23243#issuecomment-282773097
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should just allow passing in a `config` arg? This would cover more usecases than just this one.
