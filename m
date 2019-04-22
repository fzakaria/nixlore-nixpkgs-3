From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas: trouble with DYANAMIC_ARCH feature and bug in AVX512 code
Date: Mon, 22 Apr 2019 20:12:09 +0000
Message-ID: <59708.c485536175@nixpkgs.nixlore.dev>
In-Reply-To: <59708@nixpkgs.nixlore.dev>
References: <59708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59708#issuecomment-485536175
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thansk a lot. That sounds like a good start.

I also went through the sources of openblas and found that there is a `NO_AVX512` compile time flag. I will see if that solves the problem for now.
