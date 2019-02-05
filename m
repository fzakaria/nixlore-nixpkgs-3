From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [18.09] qt511: 5.11.1 -> 5.11.3, qt56 & qt59 security fixes
Date: Tue, 05 Feb 2019 04:29:14 +0000
Message-ID: <55089.c460509040@nixpkgs.nixlore.dev>
In-Reply-To: <55089@nixpkgs.nixlore.dev>
References: <55089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55089#issuecomment-460509040
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `qt511.qtbase` on darwin, also the original PR had broken qt5 on master: https://hydra.nixos.org/job/nixpkgs/trunk/qt5.qtbase.x86_64-darwin
