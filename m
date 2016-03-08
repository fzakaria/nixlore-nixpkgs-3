From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: Fix tarball hash.
Date: Tue, 08 Mar 2016 12:38:08 +0000
Message-ID: <13752.c193767602@nixpkgs.nixlore.dev>
In-Reply-To: <13752@nixpkgs.nixlore.dev>
References: <13752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13752#issuecomment-193767602
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me Travis and locally were returning a different hash then the original. Also it might be worth verifying SHAs on sparks website in case the tarball has been modified maliciously.
