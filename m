From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsof-4.87 fails on Mac OS X 10.9
Date: Tue, 30 May 2017 10:44:29 +0000
Message-ID: <4778.c304841410@nixpkgs.nixlore.dev>
In-Reply-To: <4778@nixpkgs.nixlore.dev>
References: <4778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4778#issuecomment-304841410
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell --pure -p lsof --run lsof` runs fine. This should be closed.
