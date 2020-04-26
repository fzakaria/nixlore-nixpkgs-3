From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Sun, 26 Apr 2020 22:49:51 +0000
Message-ID: <86078.c619637097@nixpkgs.nixlore.dev>
In-Reply-To: <86078@nixpkgs.nixlore.dev>
References: <86078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078#issuecomment-619637097
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nioncode You might need to recompile the C++ standard library (stdenv.cc.cc.lib) with versioned symbols. I think, this could help http://anadoxin.org/blog/control-over-symbol-exports-in-gcc.html, see "Using `ld' linker version script".
