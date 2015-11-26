From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather: init at 2.0
Date: Thu, 26 Nov 2015 18:13:27 +0000
Message-ID: <11286.c159971452@nixpkgs.nixlore.dev>
In-Reply-To: <11286@nixpkgs.nixlore.dev>
References: <11286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11286#issuecomment-159971452
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it doesn't ship with `setup.py`, there is no reason to use `buildPythonPackage`. Just use `mkDerivation`
