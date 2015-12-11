From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Move Python modules/packages to python-packages.nix
Date: Fri, 11 Dec 2015 09:50:44 +0000
Message-ID: <11572.c163892809@nixpkgs.nixlore.dev>
In-Reply-To: <11572@nixpkgs.nixlore.dev>
References: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572#issuecomment-163892809
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two components of pyside might actually be shared between Python 2 and 3. It only needs sphinx to generate documentation if I am correct. So that could be improved.
