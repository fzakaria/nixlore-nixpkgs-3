From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Wed, 23 May 2018 16:20:33 +0000
Message-ID: <40771.c391408968@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#issuecomment-391408968
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Content looks good to me, but the naming is not yet consistent: the attribute name is `standard-tar`,  package name `star`, nixpkgs folder `star`,  upstream calls it `Star` or `S tar`, sourceforce directory is `s-tar`. And there's another package called `star` (attribute and package) in nixpkgs.

We should try to be as consistent as possible to avoid confusion. Ideally, attribute, folder, and package have the same name (which cannot be `star` as that's already taken). The name should be as close as possible to the official name given by upstream.

My personal preference would be `s-tar`. But that's just a matter of taste - entirely your choice.
