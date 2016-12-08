From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hhvm: missing libdwarf.so.1
Date: Thu, 08 Dec 2016 02:20:16 +0000
Message-ID: <20994.c265634681@nixpkgs.nixlore.dev>
In-Reply-To: <20994@nixpkgs.nixlore.dev>
References: <20994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20994#issuecomment-265634681
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdwarf [started setting a soname](https://sourceforge.net/p/libdwarf/code/ci/db5765d22395412f63634e832a0b96777ed5df3f/) with #18968. Installing libdwarf.so.1 and symlinking libdwarf.so should fix it; I'm preparing a PR.
