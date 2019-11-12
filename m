From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Tue, 12 Nov 2019 10:43:48 +0000
Message-ID: <70986.c552838772@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-552838772
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run "(import ./. {}).python3.withPackages(ps: with ps; [ spyder nltk])"` ?
