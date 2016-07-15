From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 14:21:00 +0000
Message-ID: <16978.c232963823@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232963823
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For input method packages, I used dedicated packages for the `etc` [subfolders](https://github.com/NixOS/nixpkgs/blob/3e387c3e005c87566b5403d24c86f71f4945a79b/nixos/modules/i18n/input-method/default.nix#L6) and added the folders under `/etc/` via [`environment.pathsToLink`](https://github.com/NixOS/nixpkgs/blob/3e387c3e005c87566b5403d24c86f71f4945a79b/nixos/modules/config/system-path.nix#L106).

Could a similar approach for `/etc/fonts` be a way to solve this problem?  (edit: and accessorily a way to fix #16983 too?)
