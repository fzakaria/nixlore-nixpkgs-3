From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Wed, 01 Jan 2014 08:59:45 +0000
Message-ID: <1434.c31420412@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-31420412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I thought the scheme is to hardcode `sh`, except for some bootstrapping glibc versions.

> As for libc's `system', change Awk to look for`sh' in $PATH. This patch is only meant to be used during bootstrapping, where we don't know in advance the absolute file name of `sh'.
