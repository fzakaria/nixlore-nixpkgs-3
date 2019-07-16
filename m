From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] composer2nix and phpPackages.language-server: init at 5.4.6
Date: Tue, 16 Jul 2019 05:19:45 +0000
Message-ID: <58208.c511668872@nixpkgs.nixlore.dev>
In-Reply-To: <58208@nixpkgs.nixlore.dev>
References: <58208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58208#issuecomment-511668872
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As someone interested in `composer2nix` I'd love to see this completed.

Yes, me as well. I see the possibility to change how we package some PHP deps. For example we could change the things that download phar files to build it from source easily.

This would also give the opportunity to package more things that doesn't distribute phar files and requires composer to build.

> Are you just looking for some feedback from @svanderburg?

Yes.
