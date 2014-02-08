From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade bumblebee
Date: Sat, 08 Feb 2014 18:46:00 +0000
Message-ID: <1661.c34552062@nixpkgs.nixlore.dev>
In-Reply-To: <1661@nixpkgs.nixlore.dev>
References: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661#issuecomment-34552062
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More fixes:
- Removed nvidiafb from blacklisted modules (it's blacklisted by default)
- Added the CPUSchedulingPolicy=idle (I'm not sure if it changes much - bumblebee is sleeping most of the time anyway)
- Removed MODULE_DIR from environment
- Changed descriptions of unit and option.
