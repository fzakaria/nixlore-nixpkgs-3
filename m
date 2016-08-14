From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libdynd and dynd-python
Date: Sun, 14 Aug 2016 11:46:53 +0000
Message-ID: <17716.c239669381@nixpkgs.nixlore.dev>
In-Reply-To: <17716@nixpkgs.nixlore.dev>
References: <17716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17716#issuecomment-239669381
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, looks like the xcode built timed out? Cython generates very long c files that keep the compiler busy for a long time. Maybe restarting will fix it?
