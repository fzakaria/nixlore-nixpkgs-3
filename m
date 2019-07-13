From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv dns broken when hosts resolv.conf is a symlink
Date: Sat, 13 Jul 2019 09:50:52 +0000
Message-ID: <59086.c511108699@nixpkgs.nixlore.dev>
In-Reply-To: <59086@nixpkgs.nixlore.dev>
References: <59086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59086#issuecomment-511108699
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well a low tech solution might be to just add some options to `buidFHSUserEnv` which allow to conveniently specify the right paths on the host system. That would sort of document, that there might be a problem, and the user will usually know what the correct paths ought to be.
