From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inclusion of tests in Python package installations is causing collisions
Date: Tue, 03 Mar 2020 03:12:19 +0000
Message-ID: <81482.c593744810@nixpkgs.nixlore.dev>
In-Reply-To: <81482@nixpkgs.nixlore.dev>
References: <81482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81482#issuecomment-593744810
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted a [PR to Poetry's docs](https://github.com/python-poetry/poetry/pull/2122) to avoid user confusion. The particular case of tomlkit has already been [reported upstream](https://github.com/sdispater/tomlkit/issues/69).
