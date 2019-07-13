From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for setupPyGlobalFlags (2)
Date: Sat, 13 Jul 2019 11:51:38 +0000
Message-ID: <64701.c511116056@nixpkgs.nixlore.dev>
In-Reply-To: <64701@nixpkgs.nixlore.dev>
References: <64701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64701#issuecomment-511116056
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to rename the options to `buildOptions`, `globalOptions` and `installOptions` to match with `pip`. This will however break backwards compatibility for `setupPyBuildFlags` and `installFlags`.
