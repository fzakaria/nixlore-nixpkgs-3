From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: python.withPackages interpreter cannot import setuptools
Date: Sat, 09 Dec 2017 08:52:17 +0000
Message-ID: <32431.c350433598@nixpkgs.nixlore.dev>
In-Reply-To: <32431@nixpkgs.nixlore.dev>
References: <32431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32431#issuecomment-350433598
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit was causing a stack overflow (though not for me).
https://github.com/NixOS/nixpkgs/commit/859dc02fa3f42bca9b7770eb96f4fd8224cf1576
