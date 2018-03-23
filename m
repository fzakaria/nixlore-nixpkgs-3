From: "wfranzini" <wfranzini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `environment.noXlibs = true` causes openjdk to rebuild
Date: Fri, 23 Mar 2018 17:48:10 +0000
Message-ID: <26523.c375748100@nixpkgs.nixlore.dev>
In-Reply-To: <26523@nixpkgs.nixlore.dev>
References: <26523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26523#issuecomment-375748100
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

setting this flag rebuilds not only openjdk, but, I suspect, any x-enabled program installed (eg. emacs).

I find it strange that even emacs25-nox is rebuild.

It should be at least documented.
