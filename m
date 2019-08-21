From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Wed, 21 Aug 2019 22:52:38 +0000
Message-ID: <67206.c523679815@nixpkgs.nixlore.dev>
In-Reply-To: <67206@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#issuecomment-523679815
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to build `perlPackages.DBDOracle`, `phpPackages.oci8` and `python3.pkgs.cx_oracle` successfully.

Poked at the .so files on linux, and tried connecting through the python bindings. Looks good so far :-)

@aanderse, could you take a look at situation on darwin? At least the python bindings previously did work previously…
