From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated btrfsprogs from 0.20-git -> 3.12
Date: Sun, 29 Dec 2013 01:05:23 +0000
Message-ID: <1419.c31308667@nixpkgs.nixlore.dev>
In-Reply-To: <1419@nixpkgs.nixlore.dev>
References: <1419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1419#issuecomment-31308667
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need to set the uuid upon receipt as the uuid should be a sufficiently random number such that no collisions are incurred. Plus, there is no reason this third party utility should even be part of btrfsprogs. Maybe it would be worth creating a separate package for?
