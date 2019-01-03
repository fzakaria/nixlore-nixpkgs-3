From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport cpufreq opts to 18.09
Date: Thu, 03 Jan 2019 01:30:20 +0000
Message-ID: <53187.c451035777@nixpkgs.nixlore.dev>
In-Reply-To: <53187@nixpkgs.nixlore.dev>
References: <53187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53187#issuecomment-451035777
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~We should hold off on merging this because there was a problem found with TLP caused by this change:~~ (this has been worked around in 0232f5c)

https://github.com/NixOS/nixpkgs/commit/b0f10d2d531ebac8130c8f111570311ac758da8e#commitcomment-31825338
