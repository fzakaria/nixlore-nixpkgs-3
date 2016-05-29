From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcgiwrap fails to build
Date: Sun, 29 May 2016 18:42:53 +0000
Message-ID: <15791.c222375932@nixpkgs.nixlore.dev>
In-Reply-To: <15791@nixpkgs.nixlore.dev>
References: <15791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15791#issuecomment-222375932
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem as with https://github.com/NixOS/nixpkgs/commit/f0de1c75b5241544eb80e05a0ed60acc6a1e27f8 apparently, need to use `libsystemd` instead of `libsystemd-daemon`.

I'm coming with a patch.
