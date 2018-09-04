From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Tue, 04 Sep 2018 22:10:24 +0000
Message-ID: <36187.c418534370@nixpkgs.nixlore.dev>
In-Reply-To: <36187@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#issuecomment-418534370
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij `stdenv.shell` is the shell used at *build* time. That need not be the same as the shell used by the newly-built NixOS, and indeed must not be for cross-compiled NixOS.

Why not simply `buildPackages.stdenv.shell` vs. `hostPackages.stdenv.shell` then?
