From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Thu, 01 Aug 2019 14:01:59 +0000
Message-ID: <65625.c517301212@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-517301212
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanReeve You should be able to access those as `python37.pkgs.jupyterlab_server` and `python37.pkgs.notebook`. Or can omit the full path if you prefix your expression with `with python37.pkgs;`.
