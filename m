From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Sun, 13 Apr 2014 07:12:10 +0000
Message-ID: <2169.c40301258@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-40301258
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian There was just no such module prior to 3.11. You are right, but there is a number of ways to avoid this problem:
1. You can add this modules to `availableKernelModules` yourself (note: there is no need to add it to `kernelModules`).
2.  #2234.
