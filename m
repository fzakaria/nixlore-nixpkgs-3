From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dblatex: 0.3.7 -> 0.3.10, also fix for new texlive
Date: Sat, 23 Dec 2017 00:47:45 +0000
Message-ID: <32989.c353696439@nixpkgs.nixlore.dev>
In-Reply-To: <32989@nixpkgs.nixlore.dev>
References: <32989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32989#issuecomment-353696439
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. You have not updated sha256 (the new one is `1yicd861rqz78i2khl35j7nvc0ccv4jx4hzqrbhll17082vrdmkg`).
2. The patch does not apply to 0.3.10 because it no longer uses `multirow` (it uses `multirow2`).
3. Due to mass rebuild on Linux, this should go to staging (unless there is good reason to merge to master).
