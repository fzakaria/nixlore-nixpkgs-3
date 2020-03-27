From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Fix ETag patch to ignore realpath(3) error
Date: Fri, 27 Mar 2020 09:55:09 +0000
Message-ID: <80671.c604912702@nixpkgs.nixlore.dev>
In-Reply-To: <80671@nixpkgs.nixlore.dev>
References: <80671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80671#issuecomment-604912702
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at POSIX definition and though «ah but of course _some_ libc is bound to return a PATH_MAX-sized prefix of a null-terminated string». Sorry for being too pessimistic.
