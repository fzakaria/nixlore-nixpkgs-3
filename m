From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-5.3.0-lib contains 32 bit libs in lib64 and breaks buildFHSUserEnv/buildFHSChrootEnv
Date: Sun, 29 May 2016 18:25:46 +0000
Message-ID: <15033.c222375111@nixpkgs.nixlore.dev>
In-Reply-To: <15033@nixpkgs.nixlore.dev>
References: <15033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15033#issuecomment-222375111
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Do I understand correctly that `gcc_multi.cc.lib` doesn't contain 64-bit libraries now at all?

EDIT: Also, what is the difference between it and `pkgsi686Linux.gcc.cc.lib`?
