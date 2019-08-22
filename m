From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Thu, 22 Aug 2019 11:23:03 +0000
Message-ID: <67206.c523863629@nixpkgs.nixlore.dev>
In-Reply-To: <67206@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#issuecomment-523863629
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adressed all the changes, and could get `perlPackages.DBDOracle` to build on macos aswell - had to add `${oracle-instantclient.lib}/lib` to the rpath of the resulting `Oracle.bundle` file. The tests now pass there, too.
