From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-awesome_4: Readd, font-awesome_5: 5.9.0 -> 5.10.0
Date: Mon, 22 Jul 2019 07:34:18 +0000
Message-ID: <65240.c513675997@nixpkgs.nixlore.dev>
In-Reply-To: <65240@nixpkgs.nixlore.dev>
References: <65240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65240#issuecomment-513675997
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "nicer" way to solve this is a generic build function for font awesome that takes the version and sha256 as parameters (refer to to unifi or vala for some examples). Might also be good with a comment that explains why we have the _4 version.
