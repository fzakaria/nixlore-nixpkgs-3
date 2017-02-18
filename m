From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.gi-webkit2` doesn't build due to wrong javascriptcore dependency
Date: Sat, 18 Feb 2017 03:27:14 +0000
Message-ID: <20739.c280818188@nixpkgs.nixlore.dev>
In-Reply-To: <20739@nixpkgs.nixlore.dev>
References: <20739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20739#issuecomment-280818188
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make this into a PR without changing the name of the package? Using `overrideCabal super.gi-webkit2 ...`
