From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting -u in stdenv to catch invalid variables
Date: Thu, 14 Sep 2017 04:29:23 +0000
Message-ID: <29296.c329367903@nixpkgs.nixlore.dev>
In-Reply-To: <29296@nixpkgs.nixlore.dev>
References: <29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29296#issuecomment-329367903
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few from memory: `configureFlags`, `nativeBuildInputs`, `buildInputs` when empty; `dontConfigure` `dontBuild` `doCheck`, `doInstallCheck` when false.
