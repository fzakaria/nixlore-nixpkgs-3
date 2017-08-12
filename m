From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit: links to patches are broken
Date: Sat, 12 Aug 2017 14:29:44 +0000
Message-ID: <28084.c321984836@nixpkgs.nixlore.dev>
In-Reply-To: <28084@nixpkgs.nixlore.dev>
References: <28084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28084#issuecomment-321984836
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is polkit and not a dependency of polkit? Could you provide a full build log? I've just built polkit from source successfully using `nix-build '<nixpkgs>' -A polkit --check` after obtaining it from a binary cache. In addition, your command won't work as the file/dir "polkit" does not exist.
