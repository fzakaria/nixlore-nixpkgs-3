From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pytest-check on aarch64-linux
Date: Wed, 16 Dec 2026 19:15:04 +0000
Message-ID: <603112.c7782655755@nixpkgs.nixlore.dev>
In-Reply-To: <603112@nixpkgs.nixlore.dev>
References: <603112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603112#issuecomment-7782655755
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like to contribute a PR that disabled these tests? They should be disabled for all, not only aarch64-linux (one's a race, the other is a output format change in a dependency).
