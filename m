From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python - huggingface's neuralcoref for spaCy
Date: Tue, 26 May 2020 09:36:50 +0000
Message-ID: <88910.c633919674@nixpkgs.nixlore.dev>
In-Reply-To: <88910@nixpkgs.nixlore.dev>
References: <88910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88910#issuecomment-633919674
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a `callPackage` in `python-packages.nix` and then call it from the top-level, so `nix-build -A python3Packages.neuralcoref`.
