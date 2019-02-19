From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Tue, 19 Feb 2019 22:40:59 +0000
Message-ID: <53878.c465340919@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465340919
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>You mean whether you still need to modify the hash (e.g. `sha256`) attribute passed to `fetchFromGitHub`? If so, no that's not needed. It will default to a probably wrong hash (zeroed hash):

I looked at that, and I am not sure what you mean about default — I mean the case when I already have a package and want to upgrade it, so there is some sha256, and it has been fetched.
