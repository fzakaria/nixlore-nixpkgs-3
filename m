From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Wed, 13 Jun 2018 17:57:28 +0000
Message-ID: <41935.c397029316@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-397029316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L960-L965 and any other uses of `dontDisableStatic` would be better controlling this than messing with stdenv itself.
