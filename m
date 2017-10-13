From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Fri, 13 Oct 2017 06:40:02 +0000
Message-ID: <30330.c336364260@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#issuecomment-336364260
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just integrated @rycee's suggestions.
As for nixos stable,it would just pin to a stable revision of the repository,just like any other program that is fetched from GitHub.

Thus the nixpkgs stable and unstable would point to different revisions,and the stable one would be frozen to where it was when nixpkgs was frozen.
