From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python fix 9 broken packages
Date: Fri, 19 Jul 2019 07:45:42 +0000
Message-ID: <65023.c513129582@nixpkgs.nixlore.dev>
In-Reply-To: <65023@nixpkgs.nixlore.dev>
References: <65023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65023#issuecomment-513129582
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be to pin pythonPackages.jsonschema_2 and go to each package that still requires it and amend them.

We cannot have multiple versions of the same package in `python-packages.nix` because that leads to collisions when using them together.
