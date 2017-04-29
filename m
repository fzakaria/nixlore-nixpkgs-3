From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE ignores choice of XMonad window manager on first attempt
Date: Sat, 29 Apr 2017 15:31:34 +0000
Message-ID: <18238.c298175891@nixpkgs.nixlore.dev>
In-Reply-To: <18238@nixpkgs.nixlore.dev>
References: <18238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18238#issuecomment-298175891
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying 0d726295703537c074b5a19d9b463ceca9a5cecc and 1273f414a784af87363ac440af2ce948b6a656b1 should theoretically fix this (but I'm not sure that logging out and back in again workaround sounds strange)? If you want you can tast if that works if not I'll try it with your config when I backport those commits.
