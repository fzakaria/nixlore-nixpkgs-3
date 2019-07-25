From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string misuse
Date: Thu, 25 Jul 2019 13:42:32 +0000
Message-ID: <65367.c515048472@nixpkgs.nixlore.dev>
In-Reply-To: <65367@nixpkgs.nixlore.dev>
References: <65367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65367#issuecomment-515048472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but even still you only changed about 70 files, but the @GrahamcOfBorg evaluation identified over 2500 packages as needing a rebuild (see https://gist.github.com/GrahamcOfBorg/dee66ed5bcce589dd91d376878215a89). I'm wondering which parts of your changes caused this many. Probably some dependency that's used by many packages
