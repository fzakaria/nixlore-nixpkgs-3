From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Wed, 17 Jul 2019 17:31:21 +0000
Message-ID: <64962.c512449378@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#issuecomment-512449378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im not familiar at all with h3 :(

However, stdio.h should be part of libc, I'm not sure why that isn't being looked up.

One guess would be that it's using a c++ stdlib, in which the libc headers are prefixed with c, so stdio.h would need to be referenced as cstdio.h
