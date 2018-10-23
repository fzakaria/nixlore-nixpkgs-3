From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage installs cdylib to /bin
Date: Tue, 23 Oct 2018 21:52:05 +0000
Message-ID: <41090.c432434506@nixpkgs.nixlore.dev>
In-Reply-To: <41090@nixpkgs.nixlore.dev>
References: <41090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41090#issuecomment-432434506
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/commit/6ad43a0bce3603b25bcadb458d39701616d245f4 + https://github.com/NixOS/nixpkgs/commit/64d0676fe1cafc47d710f0e62ff1139814e314ad
