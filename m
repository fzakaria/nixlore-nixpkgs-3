From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Sun, 23 Aug 2015 16:08:39 +0000
Message-ID: <8299.c133870820@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-133870820
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'm interested in is reduction of runtime's closure size. Those who had games with problems when played with Runtime, please try to find out which libraries are really needed for them to work. Clearing `runtimePkgs` in `steam-runtime-wrapped` and trying to start a problematic game might be a good start.
