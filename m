From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling OpenSSL 1.1 is broken on most platforms
Date: Thu, 19 Mar 2020 09:07:31 +0000
Message-ID: <82924.c601067460@nixpkgs.nixlore.dev>
In-Reply-To: <82924@nixpkgs.nixlore.dev>
References: <82924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82924#issuecomment-601067460
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `x86_64-linux` -> `gnu64` fails even before stdenv (already when building gcc).
