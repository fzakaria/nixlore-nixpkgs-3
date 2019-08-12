From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java version shipped with android studio not runnable
Date: Mon, 12 Aug 2019 05:48:07 +0000
Message-ID: <66293.c520304866@nixpkgs.nixlore.dev>
In-Reply-To: <66293@nixpkgs.nixlore.dev>
References: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293#issuecomment-520304866
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can not reproduce this anymore. I still struggle to run my application, because libgdx comes with a per-compiled version of libwjgl which does not find it's X-dependencies. But that's probably an other issue which might be fixable by some `LD_PRELOAD` / `patchelf` magic..
