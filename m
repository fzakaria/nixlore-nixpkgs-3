From: "BrunoChevalier" <BrunoChevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sat, 11 Aug 2018 20:26:52 +0000
Message-ID: <44911.c412299577@nixpkgs.nixlore.dev>
In-Reply-To: <44911@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#issuecomment-412299577
X-GitHub-Login: BrunoChevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, doCheck=true fails for boxfort. I'm trying to figure out why the tests fail.
The other packages don't have a "make check" target.
