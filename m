From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: introduce meta.supported
Date: Sat, 07 Apr 2018 15:46:21 +0000
Message-ID: <38544.r110258812@nixpkgs.nixlore.dev>
In-Reply-To: <38544@nixpkgs.nixlore.dev>
References: <38544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38544#pullrequestreview-110258812
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think really we need to move to a tristate model as @7c6f434c and @edolstra suggest: There's a difference between "this thing is not known to work on this platform" and "this thing is known not to work on this platform" and `allowBroken` shouldn't affect the latter.
