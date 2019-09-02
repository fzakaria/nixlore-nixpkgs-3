From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: update tensorflow for 1.14
Date: Mon, 02 Sep 2019 16:02:56 +0000
Message-ID: <67952.c527194071@nixpkgs.nixlore.dev>
In-Reply-To: <67952@nixpkgs.nixlore.dev>
References: <67952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67952#issuecomment-527194071
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskellPackages.tensorflow haskellPackages.tensorflow-core-ops  haskellPackages.tensorflow-logging  haskellPackages.tensorflow-opgen haskellPackages.tensorflow-ops haskellPackages.tensorflow-proto haskellPackages.tensorflow-records haskellPackages.tensorflow-records-conduit haskellPackages.tensorflow-test
