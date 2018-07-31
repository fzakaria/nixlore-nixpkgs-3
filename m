From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.XMLParser fails to cross-compile
Date: Tue, 31 Jul 2018 15:31:31 +0000
Message-ID: <36675.c409263786@nixpkgs.nixlore.dev>
In-Reply-To: <36675@nixpkgs.nixlore.dev>
References: <36675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36675#issuecomment-409263786
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mean to instigate a scripting-language-war but it seems like a nice way around this issue would be to reimplement these scripts in a language more suitable to cross-compilation (e.g. Python). Continuing to use perl in this capacity is almost certain to be a persistent source of cross-compilation headaches.
