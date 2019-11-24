From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: Purge most parseDrvName
Date: Sun, 24 Nov 2019 23:57:50 +0000
Message-ID: <74057.c557942962@nixpkgs.nixlore.dev>
In-Reply-To: <74057@nixpkgs.nixlore.dev>
References: <74057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74057#issuecomment-557942962
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

true, a "name" of a derivation is usually "${pname}-${version}" so the function `getName` is expected to get the pname-version pair.
