From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine not executing most binaries
Date: Wed, 23 Aug 2017 23:59:53 +0000
Message-ID: <28504.c324494998@nixpkgs.nixlore.dev>
In-Reply-To: <28504@nixpkgs.nixlore.dev>
References: <28504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28504#issuecomment-324494998
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `$(nix-build --no-out-link -A pkgsi686Linux.glxinfo '<nixpkgs>')/bin/glxgears`
