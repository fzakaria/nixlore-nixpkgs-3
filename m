From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Tue, 13 Mar 2018 22:30:29 +0000
Message-ID: <36932.c372840911@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-372840911
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix builds don't depend on xcode, it's pretty likely the build works fine with just clang if the check is skipped. Otherwise there's `xcbuild` that can build certain xcode projects.
