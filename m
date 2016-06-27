From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p haskellPackages.git` fails
Date: Mon, 27 Jun 2016 08:37:28 +0000
Message-ID: <15935.c228685466@nixpkgs.nixlore.dev>
In-Reply-To: <15935@nixpkgs.nixlore.dev>
References: <15935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15935#issuecomment-228685466
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite fails ... IMHO this issue should be reported upstream since we cannot fix that, really. The best we can do is disable the test suite in our builds.
