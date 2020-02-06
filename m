From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add `buildEnv` function for additional config on the CLI SAPI
Date: Thu, 06 Feb 2020 20:50:57 +0000
Message-ID: <79377.c583104499@nixpkgs.nixlore.dev>
In-Reply-To: <79377@nixpkgs.nixlore.dev>
References: <79377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79377#issuecomment-583104499
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should name it `buildEnv` instead of `withPackages` if it takes a set as argument, and let `withPackages` be a lambda, so to be consistent with other `withPackages` functions in Nixpkgs.
