From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: 3.6.10 -> 3.6.11
Date: Sat, 07 Dec 2019 15:22:50 +0000
Message-ID: <75025.c562860136@nixpkgs.nixlore.dev>
In-Reply-To: <75025@nixpkgs.nixlore.dev>
References: <75025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75025#issuecomment-562860136
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also backport this to stable (release-19.09), as it contains a bugfix for TLS connections to twitter.com that seriously affect cawbird.
As this is a stable release, that should be possible.
