From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shinken: init at 2.4.3
Date: Fri, 01 Apr 2016 02:07:16 +0000
Message-ID: <14283.c204207575@nixpkgs.nixlore.dev>
In-Reply-To: <14283@nixpkgs.nixlore.dev>
References: <14283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14283#issuecomment-204207575
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shinken` is an application, not a library, so I will be moving it away from python-packages.nix.

I thought the installer would run tests directly, but it looks like there is a special script that needs to be run, so I will ensure that happens too.

Consider this wip. Thanks for your feedback @FRidh .
