From: "et4te" <et4te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix regex for separating lib and bin
Date: Wed, 10 Oct 2018 16:14:16 +0000
Message-ID: <48020.c428635031@nixpkgs.nixlore.dev>
In-Reply-To: <48020@nixpkgs.nixlore.dev>
References: <48020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48020#issuecomment-428635031
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with a package that produces .so / .a and it seems to work so I'm happy with it.
