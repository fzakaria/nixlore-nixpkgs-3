From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Thu, 23 Nov 2017 09:05:56 +0000
Message-ID: <31479.c346562415@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-346562415
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timor the same happens for me when zotero tries to open firefox when opening links from zotero, too. Firefox and zotero are added to the profile with nix-env -f ./nixpkgs/ -i {zotero,firefox} using the master checkout.

zotero --help does not show the help, and zotero -P does not open the profile manager, so I don't know how to try a clean profile.

Also, I don't know how to set the plugin directory. I think it's using the firefox one (my library was inside zotero-firefox before having to move to standalone).
