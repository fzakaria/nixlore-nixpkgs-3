From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.Agda won't build (demands cpphs < 1.19)
Date: Mon, 06 Apr 2015 13:20:10 +0000
Message-ID: <7201.c90062080@nixpkgs.nixlore.dev>
In-Reply-To: <7201@nixpkgs.nixlore.dev>
References: <7201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7201#issuecomment-90062080
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is probably going to be a new Agda minor release soon, which should fix the cpphs version problem (and add GHC 7.10 support):
https://code.google.com/p/agda/issues/detail?id=1482

Jailbreaking the build-tools cpphs dependency of Agda should also work for the time being.
