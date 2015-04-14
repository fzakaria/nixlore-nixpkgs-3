From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildPythonPackage overriding.
Date: Tue, 14 Apr 2015 19:02:08 +0000
Message-ID: <7381.c93021157@nixpkgs.nixlore.dev>
In-Reply-To: <7381@nixpkgs.nixlore.dev>
References: <7381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7381#issuecomment-93021157
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval: `error: attribute ‘overrideDerivation’ missing, at "/home/travis/build/NixOS/nixpkgs/pkgs/tools/system/honcho/default.nix":36:1`
