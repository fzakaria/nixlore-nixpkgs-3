From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: bump versions
Date: Wed, 03 Jul 2019 22:03:41 +0000
Message-ID: <64260.c508270177@nixpkgs.nixlore.dev>
In-Reply-To: <64260@nixpkgs.nixlore.dev>
References: <64260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64260#issuecomment-508270177
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like those packages have just added dependencies. I'm not too familiar with doing Go packaging with nix, but from the log output you can see that they require new dependencies.
