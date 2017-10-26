From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Names of Language Specific Packages (such as nodePackages)
Date: Thu, 26 Oct 2017 07:10:14 +0000
Message-ID: <30785.c339573022@nixpkgs.nixlore.dev>
In-Reply-To: <30785@nixpkgs.nixlore.dev>
References: <30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30785#issuecomment-339573022
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested it, it produces a 19 MiB cache file in ~/.cache/nix-index/files.

However it actually doesn't find the nodePackages.js-beautify. It does find the python packaged version of js-beautify as it is installable from python packages and from node packages.

Due to how there's no standard in packaging up language libraries, I'm guessing the python ecosystem is more searchable than the node packages ecosystem.
