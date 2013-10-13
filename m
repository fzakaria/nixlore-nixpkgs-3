From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Sun, 13 Oct 2013 14:07:30 +0000
Message-ID: <1053.c26218477@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-26218477
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Akonadi Nix package states:

>  buildInputs = [ qt4 soprano libxslt boost sqlite ];

I propose to change it to:

>  buildInputs = [ qt4 soprano libxslt boost mysql ];

Especially as MySQL is the upstream preferred back-end and also in practice it works a lot better then the current SQLite.
