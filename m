From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'features.h' file not found
Date: Tue, 14 Apr 2020 00:36:05 +0000
Message-ID: <85188.c613163423@nixpkgs.nixlore.dev>
In-Reply-To: <85188@nixpkgs.nixlore.dev>
References: <85188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85188#issuecomment-613163423
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It remains an open question how libc actually ends up pointing glibc, but I think you can get it from `stdenv.cc.libc`.
