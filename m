From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: add CoreText support for darwin
Date: Wed, 25 Apr 2018 20:12:15 +0000
Message-ID: <39502.c384418624@nixpkgs.nixlore.dev>
In-Reply-To: <39502@nixpkgs.nixlore.dev>
References: <39502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39502#issuecomment-384418624
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can get rid of harfbuzz-icu as well? It looks like we didn't want to enable it by default but a few packages might actually need it (IMO the override should go in the callPackage of where it's needed).
