From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cataclysm-dda{,-git}: bump version
Date: Fri, 03 May 2019 09:42:02 +0000
Message-ID: <60785.c489034151@nixpkgs.nixlore.dev>
In-Reply-To: <60785@nixpkgs.nixlore.dev>
References: <60785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60785#issuecomment-489034151
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Done.</s> I noticed that `fetchFromGitHub` is preffered to `fetchurl` when fetching from GitHub archive. Fixing it.
