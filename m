From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Fri, 28 Aug 2015 22:22:36 +0000
Message-ID: <9044.c135901274@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-135901274
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks OS X:

patching script interpreter paths in /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8
find: -perm: /0100: illegal mode string
