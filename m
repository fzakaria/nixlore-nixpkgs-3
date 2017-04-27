From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: init at 4.8
Date: Thu, 27 Apr 2017 19:22:42 +0000
Message-ID: <25230.c297813939@nixpkgs.nixlore.dev>
In-Reply-To: <25230@nixpkgs.nixlore.dev>
References: <25230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25230#issuecomment-297813939
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, we try not to maintain a bunch of different versions of things unless a package has an unstable interface and other packages depend on non-latest versions. I noticed you've submitted other versions in PRs, so I'm just wondering whether mono is unfriendly and external projects are all pinned to different versions of it. My inclination would be (based on standard semantic versioning) to have one derivation per major version number (so one for 5.x, one for 4.x, etc.), but if you tell me I'm wrong I'm not fundamentally opposed to keeping lots of versions of things around.
