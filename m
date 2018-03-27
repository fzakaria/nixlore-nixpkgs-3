From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox configuration problem
Date: Tue, 27 Mar 2018 16:32:04 +0000
Message-ID: <37898.c376590001@nixpkgs.nixlore.dev>
In-Reply-To: <37898@nixpkgs.nixlore.dev>
References: <37898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37898#issuecomment-376590001
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this is because we do not set update channel, so it stays as default which is even nightlier than nightly for Telemetry needs. I am currently trying to perform a version bump to `59.0.2` and set `MOZ_UPDATE_CHANNEL=nixpkgs` to see if telemetry will panic and switch off (which would be the desired outcome…)
