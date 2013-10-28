From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update QtCreator to 2.8.1, add Qt 5.1.1 and QtSDK
Date: Mon, 28 Oct 2013 09:19:13 +0000
Message-ID: <1082.c27197639@nixpkgs.nixlore.dev>
In-Reply-To: <1082@nixpkgs.nixlore.dev>
References: <1082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1082#issuecomment-27197639
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Nice ! As you did not seem to have yet merged it to the official repository, I added a minor change into vtk which prevents Qt versions conflicts for developers which uses it inside a development environment and with the Qt support enabled.
Also, thanks to Brian PAUL, my patch for mesa will not apply anymore with in a future release because the problematic line has been removed from the code: http://cgit.freedesktop.org/mesa/mesa/commit/?id=971c74309e25a7f40a21582f9b16e101616fb6fb thus my original problem will no longer exists =D
