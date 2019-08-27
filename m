From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-up: 1.4.2 -> 1.6.1
Date: Tue, 27 Aug 2019 03:21:39 +0000
Message-ID: <67517.c525119926@nixpkgs.nixlore.dev>
In-Reply-To: <67517@nixpkgs.nixlore.dev>
References: <67517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67517#issuecomment-525119926
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fridh, do you prefer the derivation to be specific about the python version (```python2Packages``` vs ```python3Packages```), or simply to take a ```pythonPackages``` and then have ```all-packages.nix``` override accordingly?
