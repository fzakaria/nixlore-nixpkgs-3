From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mop: init at 0.2.0
Date: Sat, 09 Jul 2016 13:02:28 +0000
Message-ID: <16728.c231533478@nixpkgs.nixlore.dev>
In-Reply-To: <16728@nixpkgs.nixlore.dev>
References: <16728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16728#issuecomment-231533478
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've squashed your commits, changed the uses of `sed` to the nixpkgs function `substituteInPlace` which is more readable and moved the entry in `all-packages.nix` to the right section. Pushed to master. Thanks!
