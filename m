From: "ollieh" <ollieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lektor: init at 2.3
Date: Thu, 07 Jul 2016 20:24:42 +0000
Message-ID: <16780.c231196391@nixpkgs.nixlore.dev>
In-Reply-To: <16780@nixpkgs.nixlore.dev>
References: <16780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16780#issuecomment-231196391
X-GitHub-Login: ollieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woops, my pypi mirror urls were 404ing, I guess because of the hash and because I'd already prefetched it, it must have just got the already downloaded one? Bit confusing that you have to put the first letter in a separate part of the URL. Fixed those, put it in alphabetical order, and added the metadata. Works on Python 2.7 and 3.3. Build seems to be failing on travis because of disk space.
