From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] buildPythonPackage/buildPythonApplication no longer provides pip nor other CLI executables in buildInputs or propagatedBuildInputs
Date: Fri, 26 Apr 2019 06:50:45 +0000
Message-ID: <60243.c486946861@nixpkgs.nixlore.dev>
In-Reply-To: <60243@nixpkgs.nixlore.dev>
References: <60243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60243#issuecomment-486946861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's intentional and due to https://github.com/NixOS/nixpkgs/pull/54182. Nix-shell should resemble as closely as possible to what you get when building the derivation. If you want to disable it, look at https://github.com/NixOS/nixpkgs/pull/60178.
