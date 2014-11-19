From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Wed, 19 Nov 2014 10:52:16 +0000
Message-ID: <2689.c63622605@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-63622605
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such a binary would just become useless the moment new GHC needs to be built.

7.10 freeze is at the end of the week so I need to know if I should be putting a version hack in Haddock for this. I'd rather not.
