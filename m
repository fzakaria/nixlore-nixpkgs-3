From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmlbox2d and gcompris: do not fix Qt version to 5.9 [WIP]
Date: Thu, 03 May 2018 15:30:44 +0000
Message-ID: <39932.c386336248@nixpkgs.nixlore.dev>
In-Reply-To: <39932@nixpkgs.nixlore.dev>
References: <39932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39932#issuecomment-386336248
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to run `gcompris` ? When I was writing the derivation for it, I had display issues (most of the SVG / sprites) did not appear. But perhaps the version bump of `qmlbox2d` fixes the issue as well.
