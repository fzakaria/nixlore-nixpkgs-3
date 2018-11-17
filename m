From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add preferLocalBuild=true; on derivations for config files and closureInfo
Date: Sat, 17 Nov 2018 22:04:19 +0000
Message-ID: <50504.c439650895@nixpkgs.nixlore.dev>
In-Reply-To: <50504@nixpkgs.nixlore.dev>
References: <50504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50504#issuecomment-439650895
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien If it is false then the derivation will always be built, no substitution will be attempted. I.e., no network traffic. At least that is my interpretation of the [description in the manual](https://github.com/NixOS/nix/blob/2f8255cba1597aa1d7afefcac0a33bec63e0ceb6/doc/manual/expressions/advanced-attributes.xml#L326-L335).
