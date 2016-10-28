From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Fri, 28 Oct 2016 21:12:54 +0000
Message-ID: <16286.c257029987@nixpkgs.nixlore.dev>
In-Reply-To: <16286@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#issuecomment-257029987
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz / @copumpkin I'm wanting to merge this. What does the `passthru` comment mean? I'm happy to patch to get this merged. GPG on Mac is broken.

FWIW I don't care about the guiSupport / x11Support since it is a harmless configuration break with a simple fix, but I'd be happy to add a patch to make one work or the other work or both work if desirable.
