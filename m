From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages collision with haskellPlatform
Date: Tue, 31 Dec 2013 17:26:08 +0000
Message-ID: <1438.c31403106@nixpkgs.nixlore.dev>
In-Reply-To: <1438@nixpkgs.nixlore.dev>
References: <1438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1438#issuecomment-31403106
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a long and detailed discussion of this issue at: https://github.com/NixOS/nixpkgs/commit/d64917ad17277b8e16893ee31533ec2e33446fa7. The short answer is: replace ghcWithPackages with ghcWithPackagesOld for the time being.
