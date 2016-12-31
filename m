From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc++3.7: fix to use with clang 3.9
Date: Sat, 31 Dec 2016 16:42:07 +0000
Message-ID: <21541.c269872703@nixpkgs.nixlore.dev>
In-Reply-To: <21541@nixpkgs.nixlore.dev>
References: <21541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21541#issuecomment-269872703
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This made me realize that we don't need clang 3.9 compiler to compile YCM. If should just compile using stdenv's gcc/clang.
