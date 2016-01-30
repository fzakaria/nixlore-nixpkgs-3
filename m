From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplified totalmem calculation for zram.nix
Date: Sat, 30 Jan 2016 22:14:37 +0000
Message-ID: <11737.c177318077@nixpkgs.nixlore.dev>
In-Reply-To: <11737@nixpkgs.nixlore.dev>
References: <11737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11737#issuecomment-177318077
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be backported as it was indeed broken. There isn't a fixed backporting policy as far as I know. So I'll merge this and push a fix for the release-15.09 branch tomorrow if nobody objects.
