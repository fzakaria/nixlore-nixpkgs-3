From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size: go applications depend on go compiler
Date: Sun, 25 Dec 2016 23:05:50 +0000
Message-ID: <21397.c269141012@nixpkgs.nixlore.dev>
In-Reply-To: <21397@nixpkgs.nixlore.dev>
References: <21397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21397#issuecomment-269141012
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, I think maybe it's because fzf uses buildGoPackage while the others use stdenv.mkDerivation.
