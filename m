From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install intellij even though it's present in nixpkgs
Date: Sun, 09 Jul 2017 15:37:38 +0000
Message-ID: <27234.c313927207@nixpkgs.nixlore.dev>
In-Reply-To: <27234@nixpkgs.nixlore.dev>
References: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234#issuecomment-313927207
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `nix-env -i idea-community` worked. I'm glad that I have it installed, but I don't feel like the underlying issue was solved; why does `nix-env -qa idea` not find this package? It's part of the package name, so I would expect it to; based on this experience, `nix-env -qa` provides little to no assistance in identifying package names.
