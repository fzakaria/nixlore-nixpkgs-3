From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Persistant Postgresql linker error
Date: Fri, 03 Mar 2017 13:56:37 +0000
Message-ID: <17722.c283959133@nixpkgs.nixlore.dev>
In-Reply-To: <17722@nixpkgs.nixlore.dev>
References: <17722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17722#issuecomment-283959133
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Does it even make sense to include non-Haskell deps like `openssl` or `postgresql.lib` in `libraryHaskellDepends`?
