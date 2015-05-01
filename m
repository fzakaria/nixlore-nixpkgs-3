From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix PHP APC pecl package name
Date: Fri, 01 May 2015 21:35:13 +0000
Message-ID: <7615.c98243347@nixpkgs.nixlore.dev>
In-Reply-To: <7615@nixpkgs.nixlore.dev>
References: <7615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7615#issuecomment-98243347
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`phpPackages` refers (currently) to php version 5.6. I just realized that we don't have `php54Packages` anymore. Not sure what to do, as we do not build packages for 5.4 anymore and APC is obsolete for newer version we can delete it, I guess.
@katyo Do you need APC for php5.4?
