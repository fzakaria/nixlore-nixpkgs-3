From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duply: No module named cryptography.hazmat.backends
Date: Tue, 30 Aug 2016 10:37:58 +0000
Message-ID: <18112.c243400461@nixpkgs.nixlore.dev>
In-Reply-To: <18112@nixpkgs.nixlore.dev>
References: <18112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18112#issuecomment-243400461
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using FRidh/nixpkgs like this

`nix-shell --pure -p duply --run 'duply test create; mkdir -p source; mkdir -p target; echo SOURCE="$PWD/source
TARGET=sftp://localhost/$PWD/target
TARGET_PASS=''" > ~/.duply/test/conf; duply test backup' -I nixpkgs=https://github.com/FRidh/nixpkgs/archive/duply.tar.gz`

still gives the same error I'm afraid.
