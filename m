From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plan9port: use C compiler from Nix
Date: Mon, 09 Sep 2019 16:35:06 +0000
Message-ID: <66404.c529562585@nixpkgs.nixlore.dev>
In-Reply-To: <66404@nixpkgs.nixlore.dev>
References: <66404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66404#issuecomment-529562585
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres it's been 15 days now, but also I just added a small adjustment so that packages that use 9l/9c don't need to have `which` in the path.
