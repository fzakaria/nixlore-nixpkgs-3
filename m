From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pkgconfig: 1.1.0 -> 1.3.1
Date: Sat, 10 Mar 2018 12:18:12 +0000
Message-ID: <36434.c372025564@nixpkgs.nixlore.dev>
In-Reply-To: <36434@nixpkgs.nixlore.dev>
References: <36434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36434#issuecomment-372025564
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its pretty likely that the "potential breaking change" breaks some things. I tried to test it myself with `nox-review`, but it ran out of memory.
