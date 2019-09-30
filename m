From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagescan: init at 3.59.2
Date: Mon, 30 Sep 2019 14:06:49 +0000
Message-ID: <69894.c536577580@nixpkgs.nixlore.dev>
In-Reply-To: <69894@nixpkgs.nixlore.dev>
References: <69894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69894#issuecomment-536577580
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was already packaged in https://github.com/NixOS/nixpkgs/pull/65223
But maybe you can:
* become a maintainer
* modify the existing package to use the community sources (I was unable to do so) so that the package does not break when epson removes old versions (see https://github.com/NixOS/nixpkgs/issues/68133 and https://github.com/NixOS/nixpkgs/pull/69376 for example)
