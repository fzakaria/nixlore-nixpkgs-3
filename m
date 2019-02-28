From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.aiounifi: init at 4 + a few other minor updates to satisfy HA
Date: Thu, 28 Feb 2019 06:55:29 +0000
Message-ID: <56508.r208913122@nixpkgs.nixlore.dev>
In-Reply-To: <56508@nixpkgs.nixlore.dev>
References: <56508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56508#pullrequestreview-208913122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please cherry pick the pyupdate bump from staging-next and then apply yours so we don't have merge conflicts later on. The pyunifi and ha-ffmpeg bumps should also be cherry picked from there.
