From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make it possible to override python3 pip
Date: Wed, 15 Jul 2015 19:35:41 +0000
Message-ID: <8813.c121722599@nixpkgs.nixlore.dev>
In-Reply-To: <8813@nixpkgs.nixlore.dev>
References: <8813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8813#issuecomment-121722599
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like packages in buildPythonPackage's propagatedBuildInputs cannot override those bundled with Python, but packages in buildInputs can. And it's only at build time, wrappers are OK.
Is that by design?
