From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Mon, 14 Oct 2019 12:54:20 +0000
Message-ID: <70573.c541660174@nixpkgs.nixlore.dev>
In-Reply-To: <70573@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#issuecomment-541660174
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i can see your point now, I've updated nix expression with `withClangPlugins` option. With this option it's possible now to build qtcreator without clang dependency at all (it will just skip compilation of all plugins that needs clang). I've also checked that test project still opens and compiles like intended.
