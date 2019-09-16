From: "juskrey" <juskrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Mon, 16 Sep 2019 16:03:50 +0000
Message-ID: <48337.c531844130@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-531844130
X-GitHub-Login: juskrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some browsers indeed show very strange caching behavior when both ETag and last-modified are present. At least Chrome seems to keep etag-ged file for a while when last-modified is old
