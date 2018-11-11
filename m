From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.1.0 -> 1.1.2
Date: Sun, 11 Nov 2018 10:41:46 +0000
Message-ID: <50226.c437659390@nixpkgs.nixlore.dev>
In-Reply-To: <50226@nixpkgs.nixlore.dev>
References: <50226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50226#issuecomment-437659390
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors might be fixed by the following upstream commit, but it does not apply cleanly to the stable branch:

https://github.com/HandBrake/HandBrake/commit/c85294a8f0bce69d5cb417f60a143663fb83772a

Maybe aarch64 should be disabled until the next major release?
