From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch derivation evaluates mkl even when mklSupport is set to false
Date: Sun, 12 Apr 2020 21:21:55 +0000
Message-ID: <85053.c612677719@nixpkgs.nixlore.dev>
In-Reply-To: <85053@nixpkgs.nixlore.dev>
References: <85053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85053#issuecomment-612677719
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Your proposed fix is already in https://github.com/NixOS/nixpkgs/pull/75827/files#diff-84b29016f8c93846ea69f3885d709770R39 -- can you see if your issue is resolved with that PR?
