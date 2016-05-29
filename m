From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-5.3.0-lib contains 32 bit libs in lib64 and breaks buildFHSUserEnv/buildFHSChrootEnv
Date: Sun, 29 May 2016 21:20:16 +0000
Message-ID: <15033.c222383377@nixpkgs.nixlore.dev>
In-Reply-To: <15033@nixpkgs.nixlore.dev>
References: <15033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15033#issuecomment-222383377
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, my question was rather about differences of `.lib` outputs (`libstdc++` and `libgcc`). For example, now `gcc_multi.cc.lib` contains only 32-bit libraries. It makes it effectively `pkgsi686Linux.gcc.cc.lib` -- there might be libraries duplication here.
