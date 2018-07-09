From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm electron-packager build to /lib64 location
Date: Mon, 09 Jul 2018 13:51:15 +0000
Message-ID: <43098.c403486287@nixpkgs.nixlore.dev>
In-Reply-To: <43098@nixpkgs.nixlore.dev>
References: <43098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43098#issuecomment-403486287
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we are not patching npm in any way, so you will have to use something like ```node2nix``` to make a nodejs application behave.
