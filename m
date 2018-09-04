From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Tue, 04 Sep 2018 21:08:32 +0000
Message-ID: <36187.c418518537@nixpkgs.nixlore.dev>
In-Reply-To: <36187@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#issuecomment-418518537
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy `pkgs.runtimeShell` vs. `stdenv.shell`. I'm confused. Why make another one?

Do you expect people to override `pkgs.runtimeShellPackage`? With what?
