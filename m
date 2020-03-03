From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Tue, 03 Mar 2020 19:12:43 +0000
Message-ID: <79115.c594118443@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-594118443
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently don't really fully support running NixOS on i686 or armv7l, and even Mozilla has problems building it on 32bit, so I wouldn't call this a major regression.

If you really want to have Firefox on 32bit in nixpkgs, fix it with the current version, or use a binary version.

If you want an older version, import from an older nixpkgs, but we don't add back unsupported and insecure software. Nixpkgs is not a dumpster for broken and unmaintained packages.
