From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wai-app-file-cgi mentions non-existant attribute
Date: Fri, 30 Dec 2016 15:09:16 +0000
Message-ID: <21498.c269781926@nixpkgs.nixlore.dev>
In-Reply-To: <21498@nixpkgs.nixlore.dev>
References: <21498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21498#issuecomment-269781926
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a simple replacement with `http-client_0_5_5` should work (that exists in `pkgs/development/haskell-modules/hackage-packages.nix`).
