From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Tue, 05 Mar 2019 16:26:44 +0000
Message-ID: <56447.c469747281@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-469747281
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke sqlalchemy_migrate:
* https://hydra.nixos.org/job/nixos/release-18.09/nixpkgs.python27Packages.sqlalchemy_migrate.x86_64-linux
* https://hydra.nixos.org/build/89918316
