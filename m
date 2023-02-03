From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Fri, 03 Feb 2023 02:14:53 +0000
Message-ID: <78449.c1414669997@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-1414669997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unavailability of Nix tooling for pinning package dependencies for some languages (i.e. Python and Node)

For Python `packageOverrides` usually works pretty well. For Node `buildNpmPackage` would work well if upstream had a `package-lock.json`, so that might be something we could ask upstream to add.
