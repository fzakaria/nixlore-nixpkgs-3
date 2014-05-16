From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: Update to 5.1.2
Date: Fri, 16 May 2014 04:04:44 +0000
Message-ID: <2653.c43294546@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653#issuecomment-43294546
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed: the package maintainers are now using a slew of perl scripts, one purpose being the generation of a `version.h` (they parse that out of the change log).

So, I've now added perl as a buildInput, and it now builds successfully.

I'm going to play around with a workaround and be right back with (hopefully good) news.
