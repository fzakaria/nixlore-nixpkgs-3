From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raiblocks: init at 9.0 [WIP]
Date: Mon, 08 Jan 2018 08:01:00 +0000
Message-ID: <33574.c355902245@nixpkgs.nixlore.dev>
In-Reply-To: <33574@nixpkgs.nixlore.dev>
References: <33574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33574#issuecomment-355902245
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy-paste from elsewhere: "just a wild guess but maybe you need pkgconfig? https://nixos.wiki/wiki/Packaging_Software#Configure_Scripts_that_are_using_pkgconfig  . if not you will need to check how "boost" would be searched directly in the scripts. there is also https://github.com/clemahieu/raiblocks/blob/master/ci/ubuntu_prep.sh which sets up ubuntu, and it has "a lot" of auxiliary dependencies. not sure what else will be needed. i see at least autotools there"

EDIT: Adding pkgconfig to nativeBuildInputs didn't help.
