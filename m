From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add ghcForStatic
Date: Mon, 07 Jul 2014 13:09:13 +0000
Message-ID: <3194.c48175580@nixpkgs.nixlore.dev>
In-Reply-To: <3194@nixpkgs.nixlore.dev>
References: <3194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3194#issuecomment-48175580
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly, the code that sets up these Haskell packages is a mess. I'm sure this whole boot-strapping logic can be simplified quite a bit. It's just that worrying about this kind of thing is exhausting and inconvenient, so I typically prefer flashier tasks such as updating some library. :-)
