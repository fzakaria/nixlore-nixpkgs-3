From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size reduction
Date: Thu, 23 Apr 2015 17:10:57 +0000
Message-ID: <7117.c95657579@nixpkgs.nixlore.dev>
In-Reply-To: <7117@nixpkgs.nixlore.dev>
References: <7117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7117#issuecomment-95657579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, mariadb on 14.12 has output size [464 MB](http://hydra.nixos.org/build/20617780#tabs-details). Was it always so? Maybe it would be worth to backport some commits in there, as on staging I can "only" see ~~125~~66 MB size (EDIT: for the $lib output, without changes from my branch).
