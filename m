From: "jhjourdan" <jhjourdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Wed, 05 Sep 2018 15:17:47 +0000
Message-ID: <45566.c418769827@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-418769827
X-GitHub-Login: jhjourdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The development of Verasco is currently in pause and there exists no recent release. Therefore, indeed, it is incompatible with recent versions of Menhir.

Perhaps the package maintainers could create a dependency from Verasco to the old version of Menhir ?
