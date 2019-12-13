From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] jetbrains.* 2019.2.* -> 2019.3
Date: Fri, 13 Dec 2019 10:35:04 +0000
Message-ID: <73879.c565390869@nixpkgs.nixlore.dev>
In-Reply-To: <73879@nixpkgs.nixlore.dev>
References: <73879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73879#issuecomment-565390869
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that the macOS bintray repository for JetBrains Runtime is currently [`intellij-jdk`](https://github.com/NixOS/nixpkgs/blob/492be34fc98b5a119ccb014df2cf0848838a9ad6/pkgs/development/compilers/jetbrains-jdk/default.nix#L19) and not `intellij-jbr` as it should be.

See also: #75171
