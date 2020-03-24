From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Tue, 24 Mar 2020 21:55:44 +0000
Message-ID: <82892.c603525326@nixpkgs.nixlore.dev>
In-Reply-To: <82892@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#issuecomment-603525326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

true, also, if these are just plain python packages, it's enough to create a virtualenv/pipenv/conda env/poetry env with nix, and just jump into using normal python tooling to solve your needs.

Main reason to add python packages is so that python applications can be exported, or a python package that has some native dependencies which may not play nicely in a nix-shell
