From: "hhomar" <hhomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Tue, 18 Jul 2017 21:02:34 +0000
Message-ID: <24137.c316196858@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-316196858
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this still work for you? I'm running into the same problem, but xorg.libXcursor is installed.

I can workaround the problem by adding the libXcursor path to LD_LIBRARY_PATH, but that seems like a horrible hack.
