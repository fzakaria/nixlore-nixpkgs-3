From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd : use correct path for read/write configuration
Date: Fri, 16 Nov 2018 23:50:04 +0000
Message-ID: <50478.c439563007@nixpkgs.nixlore.dev>
In-Reply-To: <50478@nixpkgs.nixlore.dev>
References: <50478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50478#issuecomment-439563007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds a postfix: https://gitlab.freedesktop.org/libfprint/fprintd/blob/master/src/Makefile.am#L17
