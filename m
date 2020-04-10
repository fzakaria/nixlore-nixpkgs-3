From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Brother MFC6490CW driver
Date: Fri, 10 Apr 2020 15:22:44 +0000
Message-ID: <84798.r391493461@nixpkgs.nixlore.dev>
In-Reply-To: <84798@nixpkgs.nixlore.dev>
References: <84798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84798#pullrequestreview-391493461
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like this single file packaging. I see this is a hybrid in between the `pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix` single nix file and other lpr / cupswrapper multi nix files packages.

Only issue is with the lpr package name. Also, surround bash variable expansion with double quotes.
