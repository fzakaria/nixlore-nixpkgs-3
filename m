From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cataclysm-dda{,-git}: fix share directory
Date: Wed, 24 Jan 2018 13:49:02 +0000
Message-ID: <34144.c360140016@nixpkgs.nixlore.dev>
In-Reply-To: <34144@nixpkgs.nixlore.dev>
References: <34144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34144#issuecomment-360140016
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I tested it on a NixOS box (build succeeded) and found that gettext works for the git version but does not for  version 0.C. On macOS, it works for both 0.C and git versions. Needs more investigation. Though another problem found, this PR itself can be merged, I think.
