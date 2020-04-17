From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Fri, 17 Apr 2020 17:13:42 +0000
Message-ID: <85451.r395631563@nixpkgs.nixlore.dev>
In-Reply-To: <85451@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#pullrequestreview-395631563
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, though I would be interested to know why prepending pulseaudio (and systemd) to runpath fixes the problem? Those are the first entries in `RUNPATH` of `bin/teams` already (per `readelf -d`).

Reviewed-by: liff <liff@users.noreply.github.com>
