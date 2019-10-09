From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] More closure size improvements for NixOS 19.09
Date: Wed, 09 Oct 2019 09:34:03 +0000
Message-ID: <70025.c539921684@nixpkgs.nixlore.dev>
In-Reply-To: <70025@nixpkgs.nixlore.dev>
References: <70025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70025#issuecomment-539921684
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was this not relevant for master? This ends up being weird because now we need to fix up eg. kea which broke because of the mariadb change, but only in release-19.09. That's not a divergence I'm used to seeing.

The relevant parts of this are in master, but the branches had already diverged to the point that I couldn't blindly cherry-pick the changes into the release branch.
