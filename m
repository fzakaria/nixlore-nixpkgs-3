From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyancat: init at 1.5.2
Date: Sun, 12 May 2019 16:33:16 +0000
Message-ID: <61356.c491610000@nixpkgs.nixlore.dev>
In-Reply-To: <61356@nixpkgs.nixlore.dev>
References: <61356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61356#issuecomment-491610000
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If modules are the main source for the slowdown, would it be acceptable if I just remove the module? The module is just for enabling the telnet server, which is an optional component for this package. I'm totally fine with using NUR if this doesn't work out, though.
