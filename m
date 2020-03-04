From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: allow static compilation
Date: Wed, 04 Mar 2020 18:27:23 +0000
Message-ID: <70024.c594730054@nixpkgs.nixlore.dev>
In-Reply-To: <70024@nixpkgs.nixlore.dev>
References: <70024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70024#issuecomment-594730054
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIX_LDFLAGS shouldn't be necessary with https://github.com/NixOS/nix/pull/3194. I'm a bit behind on updating this PR. Feel free to open one with yours. We may just have to check in that .patch.
