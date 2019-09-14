From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Sat, 14 Sep 2019 16:34:46 +0000
Message-ID: <68687.c531493806@nixpkgs.nixlore.dev>
In-Reply-To: <68687@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#issuecomment-531493806
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using pytest4 isn't an option due to having multiple version of a package in the python ecosystem (they all get loaded on to PYTHONPATH, so you can't seperate them)
