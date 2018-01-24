From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Wed, 24 Jan 2018 16:28:49 +0000
Message-ID: <34207.c360191187@nixpkgs.nixlore.dev>
In-Reply-To: <34207@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#issuecomment-360191187
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably best for someone else to review too for the not cross/stdenv-related bits? But looks good to me. Eventually, when we've committed all your musl-cross stuff, I soon as well just get rid of `useMusl` and rely on that, but this is the right first step. Thanks!
