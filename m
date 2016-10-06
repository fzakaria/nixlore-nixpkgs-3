From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idrisPackages.optparse: init at 2016-06-18 [wip]
Date: Thu, 06 Oct 2016 11:13:18 +0000
Message-ID: <19018.c251933433@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018#issuecomment-251933433
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, this seems to be happening for any library that doesn't ship with idris itself. `idris --libdir` is showing the right directory though... I wonder if library lookup has changed some other way
