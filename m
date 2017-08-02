From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert libs to a fixed-point
Date: Wed, 02 Aug 2017 01:46:18 +0000
Message-ID: <27797.c319544795@nixpkgs.nixlore.dev>
In-Reply-To: <27797@nixpkgs.nixlore.dev>
References: <27797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27797#issuecomment-319544795
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I'm having a hard time writing the docs because not much has changed. Maybe:

> It is now required to import the top level `lib` library instead of individual library sets. Before you could `import <nixpkgs/lib/attrsets.nix>` and you must now `(import <nixpkgs/lib>).attrsets`.
