From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon
Date: Sun, 09 Apr 2017 08:53:09 +0000
Message-ID: <24600.c292773307@nixpkgs.nixlore.dev>
In-Reply-To: <24600@nixpkgs.nixlore.dev>
References: <24600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24600#issuecomment-292773307
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it's little bit more complicated because it needs lots of NodeJS dependencies for the frontend stuff and node2nix fails to produce working nix expressions. Also, some gems need overrides because they won't build either.
