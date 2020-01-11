From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep.base fails with undefined symbol: xmemdup
Date: Sat, 11 Jan 2020 21:05:36 +0000
Message-ID: <76927.c573354391@nixpkgs.nixlore.dev>
In-Reply-To: <76927@nixpkgs.nixlore.dev>
References: <76927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76927#issuecomment-573354391
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnustep.base` has always tried to use `clang`, and before the GCC upgrade it succeeded. This is I believe correct, and indeed it fails to build with GCC.
