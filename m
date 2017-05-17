From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nikola: init at 7.8.4
Date: Wed, 17 May 2017 06:47:48 +0000
Message-ID: <25849.c302001307@nixpkgs.nixlore.dev>
In-Reply-To: <25849@nixpkgs.nixlore.dev>
References: <25849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25849#issuecomment-302001307
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nix extra dependencies or modes are usually specified by taking additional arguments such as `fullDependencies` or `interactive`.

You can then use this in the .nix file to tell it how it should be built differently if these are set. Users would have to specify an override for these options in their nixpkgs configuration, which isn't ideal but is possible.
