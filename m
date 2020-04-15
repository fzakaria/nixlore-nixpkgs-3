From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.sqlsrv: 5.8.0 -> 5.8.1
Date: Wed, 15 Apr 2020 18:11:43 +0000
Message-ID: <85319.c614196120@nixpkgs.nixlore.dev>
In-Reply-To: <85319@nixpkgs.nixlore.dev>
References: <85319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85319#issuecomment-614196120
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu @talyz I'm having a little issue with this one... any ideas?
```
~/nixpkgs> nix-build -E 'with import ~/nixpkgs {}; php.withExtensions (e: [ e.pdo_sqlsrv ])'                                                                                                        
error: attribute 'pdo' missing, at /home/aaron/nixpkgs/lib/strings-with-deps.nix:67:71
(use '--show-trace' to show detailed location information)
```
