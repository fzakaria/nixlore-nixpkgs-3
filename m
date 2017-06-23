From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-store --verify --check-contents
Date: Fri, 23 Jun 2017 15:32:26 +0000
Message-ID: <26744.c310697681@nixpkgs.nixlore.dev>
In-Reply-To: <26744@nixpkgs.nixlore.dev>
References: <26744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26744#issuecomment-310697681
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> --repair
           Fix corrupted or missing store paths by redownloading or rebuilding them. Note that this is slow
           because it requires computing a cryptographic hash of the contents of every path in the closure of
           the build. Also note the warning under nix-store --repair-path.
