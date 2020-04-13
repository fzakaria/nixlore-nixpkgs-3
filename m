From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages and llvmPackages_latest are outdated
Date: Mon, 13 Apr 2020 09:02:06 +0000
Message-ID: <84099.c612817583@nixpkgs.nixlore.dev>
In-Reply-To: <84099@nixpkgs.nixlore.dev>
References: <84099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84099#issuecomment-612817583
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv correct, I missed the llvmPackages part, I am now looking into it and will open a PR (#85143) once I know it works on linux.
It could be a problem for darwin, since it uses clang as default compiler as far as I know.
