From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Create libtinfo symlink
Date: Thu, 22 Dec 2016 10:32:32 +0000
Message-ID: <21350.c268771776@nixpkgs.nixlore.dev>
In-Reply-To: <21350@nixpkgs.nixlore.dev>
References: <21350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21350#issuecomment-268771776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The worst thing now is that such builds would have to be performed twice - once for master and again in staging (due to other mass-rebuild changes in there).
