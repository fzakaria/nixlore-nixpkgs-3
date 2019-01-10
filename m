From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.aeson fails to configure on ghc < 8.6
Date: Thu, 10 Jan 2019 12:30:19 +0000
Message-ID: <53620.c453079759@nixpkgs.nixlore.dev>
In-Reply-To: <53620@nixpkgs.nixlore.dev>
References: <53620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53620#issuecomment-453079759
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There're bits in https://github.com/NixOS/nixpkgs/pull/53748 relevant to this one (adds `contravariant` as a dependency).
