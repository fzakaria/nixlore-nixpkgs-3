From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Tue, 15 May 2018 08:56:34 +0000
Message-ID: <40470.c389094506@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389094506
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically we build packages with bindings, and put those in a separate output. We can then wrap that output in `python-packages.nix`. There are some examples there.
