From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 13:24:01 +0000
Message-ID: <43219.c403287617@nixpkgs.nixlore.dev>
In-Reply-To: <43219@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#issuecomment-403287617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `dkimpy` both, an application and a library? If so you can keep it under `pythonPackages` but please reflect this in your commit message. In `all-packages.nix`, please use `toPythonApplication`.
