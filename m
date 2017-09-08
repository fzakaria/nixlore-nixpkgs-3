From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: fix build with gcc6
Date: Fri, 08 Sep 2017 13:10:37 +0000
Message-ID: <28996.c328099080@nixpkgs.nixlore.dev>
In-Reply-To: <28996@nixpkgs.nixlore.dev>
References: <28996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28996#issuecomment-328099080
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing changed in the package, Nixos started to export LD=ld and packages began to break^^ I don't remember why that was done, but qt5-base had the same problem.
