From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: escape sequences displayed verbatim in man ("xterm" terminfo is used)
Date: Wed, 22 Apr 2015 21:15:25 +0000
Message-ID: <7269.c95338370@nixpkgs.nixlore.dev>
In-Reply-To: <7269@nixpkgs.nixlore.dev>
References: <7269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7269#issuecomment-95338370
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you `export LESS=r`, it should display fine. It confused me as well when I started using NixOS. Maybe it should be the default.
