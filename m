From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: how to make a patch file with git
Date: Fri, 17 Nov 2017 23:27:47 +0000
Message-ID: <31778.c345393166@nixpkgs.nixlore.dev>
In-Reply-To: <31778@nixpkgs.nixlore.dev>
References: <31778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31778#issuecomment-345393166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to use `filterdiff --strip=0 --clean` like [`fetchpatch`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchpatch/default.nix) does?
