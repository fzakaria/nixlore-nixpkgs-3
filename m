From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 1.4.0 -> 1.5.0
Date: Fri, 02 Jun 2017 21:11:54 +0000
Message-ID: <26322.c305910333@nixpkgs.nixlore.dev>
In-Reply-To: <26322@nixpkgs.nixlore.dev>
References: <26322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26322#issuecomment-305910333
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are two broken symlinks in the radare package:

```
r2-docker -> /build/radare2-1.5.0/sys/r2-docker.sh
r2-indent -> /build/radare2-1.5.0/sys/indent.sh
```
