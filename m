From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta priority is ignored
Date: Fri, 17 Apr 2015 15:06:40 +0000
Message-ID: <7425.c94004578@nixpkgs.nixlore.dev>
In-Reply-To: <7425@nixpkgs.nixlore.dev>
References: <7425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7425#issuecomment-94004578
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.priority should be used by nix-env, as stated by the manpage: http://lxr.devzen.net/source/xref/nix/src/nix-env/nix-env.cc#211
