From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Wed, 25 Sep 2019 11:28:17 +0000
Message-ID: <39604.c534977797@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-534977797
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to have another go at this, like @matthewbauer mentioned, we are going to want to build this from source. I'm going to start with patching the electron-builder and make a PR for it, after that, it should be easy. Similarly what I did with yakyak https://github.com/NixOS/nixpkgs/pull/69393 (in case someone here is up for code-reviewing it). I close this PR for now.
