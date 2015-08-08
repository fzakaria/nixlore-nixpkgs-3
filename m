From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio fails to build plugins downloaded from plugins repository
Date: Sat, 08 Aug 2015 09:29:22 +0000
Message-ID: <9163.c128943730@nixpkgs.nixlore.dev>
In-Reply-To: <9163@nixpkgs.nixlore.dev>
References: <9163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9163#issuecomment-128943730
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes no sense. `make` is part of our standard environment; that tool cannot possibly be missing from the build.
