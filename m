From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: update to 0.10 release
Date: Sun, 11 May 2014 21:30:46 +0000
Message-ID: <2398.c42783935@nixpkgs.nixlore.dev>
In-Reply-To: <2398@nixpkgs.nixlore.dev>
References: <2398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2398#issuecomment-42783935
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've pushed some changes. The snapshot now uses `mkDerivation` like any other software, and a couple configure options are passed along to make the build system use the snapshot. I've set `useChroot = true` in my config.nix, and it's in the process of being built.
