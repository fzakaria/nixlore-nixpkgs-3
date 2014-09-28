From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Sun, 28 Sep 2014 22:07:33 +0000
Message-ID: <4065.c57102104@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-57102104
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just jumping in and noticing NIX_GHC_PACKAGE_PATH.  There is a security aspect of introducing this environment variable.

Could there be components that depend on nobody being able to redefine what a program does by controlling this environment variable?
