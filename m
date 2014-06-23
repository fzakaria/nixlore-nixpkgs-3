From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake complains with "sh: ps: command not found" in Nix on darwin
Date: Mon, 23 Jun 2014 09:59:32 +0000
Message-ID: <2561.c46825667@nixpkgs.nixlore.dev>
In-Reply-To: <2561@nixpkgs.nixlore.dev>
References: <2561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2561#issuecomment-46825667
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a similar problem report in macports. 
https://lists.macosforge.org/pipermail/macports-dev/2013-December/025478.html

Shall we include /bin/ps visible in cmake environment in darwin systems?
