From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googlesans{-static}: init at 14.000, googlesans-flex: init at 6.000
Date: Sun, 01 Nov 2026 13:39:35 +0000
Message-ID: <572304.rc4435859738@nixpkgs.nixlore.dev>
In-Reply-To: <572304.rc4435220556@nixpkgs.nixlore.dev>
References: <572304@nixpkgs.nixlore.dev> <572304.rc4435220556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572304#discussion_r4435859738
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101133935.6OTuKY2Rgczre7lsYirfov_Cuepd0z5MVGWG7aYf5jU@z>

> diff --git a/pkgs/by-name/go/googlesans-static/package.nix b/pkgs/by-name/go/googlesans-static/package.nix

I was wondering about it as well!

My intention was not to bloat `all-packages.nix` any further unless necessary.
There are instances of simple package overrides like [`p7zip-rar`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/p7/p7zip-rar/package.nix) and [`sfrotz`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sf/sfrotz/package.nix) and the `pkgs/by-name` README mentions such overrides as well:
https://github.com/NixOS/nixpkgs/blob/0dec4b6e53a77551dc218f7ead7b0fca11bab0ec/pkgs/by-name/README.md?plain=1#L91-L105

So I believe it's fine? Any clarification if I'm wrong would be appreciated though.
