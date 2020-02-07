From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make myself a maintainer
Date: Fri, 07 Feb 2020 21:54:07 +0000
Message-ID: <79455.c583631915@nixpkgs.nixlore.dev>
In-Reply-To: <79455@nixpkgs.nixlore.dev>
References: <79455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79455#issuecomment-583631915
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, is that the general code style for commit messages in nixpkgs?

Usually it's an attribute path or a file path https://github.com/NixOS/nixpkgs/commits/master/maintainers.
In this case the directory is not uppercase, and the attribute in `stdenv.lib` is `maintainers`.
