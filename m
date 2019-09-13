From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] emacs-packages: Drop deprecated package sets
Date: Fri, 13 Sep 2019 10:54:32 +0000
Message-ID: <66301.c531192864@nixpkgs.nixlore.dev>
In-Reply-To: <66301@nixpkgs.nixlore.dev>
References: <66301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66301#issuecomment-531192864
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if someone is still listening here but just in case:

It seems that the `emacsPackages.colorThemeSolarized` package marked as broken has an already fixed version in `emacsPackages.solarized-theme`. Should we just point the former to the latter for backwards compatibility (perhaps with some deprecation notice) or is there any value on keeping the broken one?
