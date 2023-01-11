From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Wed, 11 Jan 2023 21:54:31 +0000
Message-ID: <40128.c1379534831@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-1379534831
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just encountered this trying to build [lzo](https://hackage.haskell.org/package/lzo) which depends on [digest-sig](https://hackage.haskell.org/package/digest-sig).
