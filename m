From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 12:15:33 +0000
Message-ID: <40149.c388346755@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388346755
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need something along those lines:
https://github.com/NixOS/nixpkgs/blob/d283368d73482886808b87453b838e1e85a392db/pkgs/os-specific/darwin/apple-source-releases/libsecurity_filedb/default.nix#L8-L12
