From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Sun, 12 Oct 2014 15:44:08 +0000
Message-ID: <4499.c58805580@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58805580
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga, git ids are more or less random hashes that don't increment monotonously for new version, which breaks `nix-env -u`. Such hashes shouldn't be used as version numbers anywhere. If you are aware of any package that does this, please let me know because this is a bug that should be fixed.
