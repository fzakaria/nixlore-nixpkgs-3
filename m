From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wheel python package unpack failed using fetchPypi
Date: Fri, 13 Jul 2018 10:06:45 +0000
Message-ID: <43468.c404789022@nixpkgs.nixlore.dev>
In-Reply-To: <43468@nixpkgs.nixlore.dev>
References: <43468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43468#issuecomment-404789022
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will also need to pass `format = "wheel";` to `buildPythonPackage` / `overridePythonAttrs`.
