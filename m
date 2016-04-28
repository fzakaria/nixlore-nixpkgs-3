From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: wrong path fallout from multiple outputs
Date: Thu, 28 Apr 2016 11:04:44 +0000
Message-ID: <15049.c215389952@nixpkgs.nixlore.dev>
In-Reply-To: <15049@nixpkgs.nixlore.dev>
References: <15049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15049#issuecomment-215389952
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this on staging by instead changing the default value for `config.hardware.pulseaudio.package` so that it points to the `.out` output only. I leave it to the other reviewers to decide which solution they like better; there are probably arguments in favor of either.
