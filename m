From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders cleanup
Date: Tue, 10 May 2016 05:54:44 +0000
Message-ID: <15347.c218065667@nixpkgs.nixlore.dev>
In-Reply-To: <15347@nixpkgs.nixlore.dev>
References: <15347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15347#issuecomment-218065667
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building against anything other than the headers used to build libc
> doesn't really make any sense.

Why not? It wouldn't be particularly nice to have a mass rebuild every couple of months in case we had a package which really depended on bleeding-edge headers.
