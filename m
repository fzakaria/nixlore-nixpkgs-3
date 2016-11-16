From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Wed, 16 Nov 2016 09:27:24 +0000
Message-ID: <20455.c260896396@nixpkgs.nixlore.dev>
In-Reply-To: <20455@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#issuecomment-260896396
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thx, for the effort, this unblocks upgrades link pgadmin4 as self-packaged qt5 app. Does the wrapper/nix-expression build the plugin libqcocoa.dylib, too? On OSX, some qt-based apps can be bundled as self-contained: http://doc.qt.io/qt-5/osx-deployment.html
