From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Thu, 05 May 2016 13:11:33 +0000
Message-ID: <15227.c217148638@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-217148638
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `mkDerivation` could use `src.meta.homepage` if `meta.homepage` is missing?
