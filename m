From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.7 fails to build on darwin
Date: Mon, 16 Jul 2018 19:18:55 +0000
Message-ID: <43619.c405351844@nixpkgs.nixlore.dev>
In-Reply-To: <43619@nixpkgs.nixlore.dev>
References: <43619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43619#issuecomment-405351844
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the attribute name, so `nix-env -iA python3`. That will give you Python 3.6. I don't know what the status is of 3.7 on Darwin.
