From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python setuptools broken, taking out a number of python packages
Date: Sun, 05 Mar 2017 09:46:41 +0000
Message-ID: <23483.c284216939@nixpkgs.nixlore.dev>
In-Reply-To: <23483@nixpkgs.nixlore.dev>
References: <23483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23483#issuecomment-284216939
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master at cd18b65432df1ac3888bb63b78c0af19232c8a14 produces
```
$ nix-build -A python34Packages.setuptools
/nix/store/nc458vvm045sz3imid2ykc7w5ba060j0-python3.4-setuptools-30.2.0
```
