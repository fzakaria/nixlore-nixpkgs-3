From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Sat, 22 Jun 2013 05:44:24 +0000
Message-ID: <649.c19851654@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19851654
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand, you mean that nix will create to separate binary package for mesa-noglu and mesa-noglu-drivers ...

By the way on my conf (a modern i7DELL with nvidia card), nouveau seems to work better than the proprietary driver (I had to switch to nouveau to try to test weston).

Finally, until weston runs, all this is pretty useless ... It is strange I fail because people on arch or ubuntu have it working ...
