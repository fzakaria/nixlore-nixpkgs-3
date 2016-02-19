From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonApplication: function for building Python applications
Date: Fri, 19 Feb 2016 09:43:04 +0000
Message-ID: <13118.c186140696@nixpkgs.nixlore.dev>
In-Reply-To: <13118@nixpkgs.nixlore.dev>
References: <13118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13118#issuecomment-186140696
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is needed then is to replace all occurrences of `buildPythonPackage` with `buildPythonApplication` outside of
- `pkgs/top-level/python-packages.nix`
- `pkgs/development/python-modules/`
