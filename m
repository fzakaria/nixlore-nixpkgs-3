From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipes: init at 20180930
Date: Mon, 01 Oct 2018 02:12:40 +0000
Message-ID: <47551.c425772629@nixpkgs.nixlore.dev>
In-Reply-To: <47551@nixpkgs.nixlore.dev>
References: <47551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47551#issuecomment-425772629
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: nevermind, it works when installed with nix-env.

Doing ```nix-build -A snipes $(pwd) && result/bin/snipes``` works for me. 

FYI, the new commit just pushed should fix the arm build.
