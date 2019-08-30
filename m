From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run x86 binaries on x86_64 (Exec format error)
Date: Fri, 30 Aug 2019 11:32:42 +0000
Message-ID: <51097.c526567632@nixpkgs.nixlore.dev>
In-Reply-To: <51097@nixpkgs.nixlore.dev>
References: <51097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51097#issuecomment-526567632
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not too familiar with stdenv. Is this expected behaviour that a 64-bit system uses 32-bit binaries? This issue is reproducible building `glibc` as well.
