From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: fix cross-compilation of extension modules
Date: Fri, 04 Jan 2019 22:50:00 +0000
Message-ID: <53320.c451592229@nixpkgs.nixlore.dev>
In-Reply-To: <53320@nixpkgs.nixlore.dev>
References: <53320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53320#issuecomment-451592229
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PYTHON_FOR_BUILD` should supposedly always be set when cross-compiling. First, let's see whether we can set `strictDeps = true;` in `buildPythonPackage` and fix the outfall of that.
