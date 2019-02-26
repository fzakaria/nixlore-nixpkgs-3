From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use runtimeShell instead of stdenv.shell whenever possible
Date: Tue, 26 Feb 2019 14:09:14 +0000
Message-ID: <56408.c467451825@nixpkgs.nixlore.dev>
In-Reply-To: <56408@nixpkgs.nixlore.dev>
References: <56408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56408#issuecomment-467451825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh from my understanding only packages needed for build are in `stdenv` like coreutils, the build shell and the compiler.
