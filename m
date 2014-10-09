From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysstat FTBFS on linux (non-nixos) hosts
Date: Thu, 09 Oct 2014 16:00:05 +0000
Message-ID: <4441.c58532038@nixpkgs.nixlore.dev>
In-Reply-To: <4441@nixpkgs.nixlore.dev>
References: <4441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4441#issuecomment-58532038
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously `DESTDIR` must be defined. https://github.com/sysstat/sysstat/blob/master/Makefile.in#L369
