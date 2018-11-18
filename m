From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Sun, 18 Nov 2018 23:15:49 +0000
Message-ID: <50562.c439735047@nixpkgs.nixlore.dev>
In-Reply-To: <50562@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#issuecomment-439735047
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing with libc = null, it should only build gcc once. Is that the case currently @ericson2314
