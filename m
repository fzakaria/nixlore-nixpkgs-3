From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.docutils fails to build on Darwin
Date: Tue, 27 Nov 2018 06:10:49 +0000
Message-ID: <51096.c441937962@nixpkgs.nixlore.dev>
In-Reply-To: <51096@nixpkgs.nixlore.dev>
References: <51096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51096#issuecomment-441937962
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://stackoverflow.com/a/19961403/429232 says the standard solution is to set the locale env vars sensibly, but that's not going to make it into the nix build environment.
