From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 11:08:35 +0000
Message-ID: <2447.c41900309@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41900309
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the systems I use sets `$TZDIR`, so I'm not sure what problem this change solves. Glibc finds the time zone through `/etc/localtime`.
