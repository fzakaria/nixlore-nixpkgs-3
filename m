From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 10 Mar 2019 11:16:58 +0000
Message-ID: <43795.c471278653@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-471278653
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 In the latest `release-19.03` branch  GHC can no longer be built with the Musl libc so one can no longer build fully statically linked haskell executables. I've bisected and found the offending commit (a musl upgrade) and gave more information in #57238
