From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mumble doesn't display anything
Date: Sun, 02 Dec 2018 16:54:58 +0000
Message-ID: <51196.c443522429@nixpkgs.nixlore.dev>
In-Reply-To: <51196@nixpkgs.nixlore.dev>
References: <51196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51196#issuecomment-443522429
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The non-git mumble also complains about OpenGL stuff:
> 
> ```
> Plugins: Failed to load libmumble.so.1.2.19: Cannot load library /nix/store/9nck97sy499g5r5rvpdhppp0hpcv7hbf-mumble-1.2.19/lib/libmumble.so.1.2.19: (/nix/store/9nck97sy499g5r5rvpdhppp0hpcv7hbf-mumble-1.2.19/lib/libmumble.so.1.2.19: undefined symbol: glPopClientAttrib)
> ```
> but this doesn't seem to be related, [6370fa1](https://github.com/NixOS/nixpkgs/commit/6370fa197f40060e592cafc792e8150b641a4e81) fixes this error message but not the blank window issue.

I don't think is is an error that needs to be fixed. See: https://github.com/mumble-voip/mumble/issues/3293#issuecomment-355061249
