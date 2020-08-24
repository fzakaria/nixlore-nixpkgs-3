From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copper: init at 4.4
Date: Mon, 24 Aug 2020 15:55:49 +0000
Message-ID: <88545.c679212991@nixpkgs.nixlore.dev>
In-Reply-To: <88545@nixpkgs.nixlore.dev>
References: <88545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88545#issuecomment-679212991
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> running coc or collvm gives me `/nix/store/daraq50260yqj003inkgsvyxpfqnf3w6-copper-4.4/bin/coc: line 35: copper-c: command not found`. Should this work?

Those are the scripts for the LLVM and C backends. This package only builds the x64 backend.
