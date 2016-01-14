From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mates: fix hash
Date: Thu, 14 Jan 2016 15:51:19 +0000
Message-ID: <11926.c171679866@nixpkgs.nixlore.dev>
In-Reply-To: <11926@nixpkgs.nixlore.dev>
References: <11926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11926#issuecomment-171679866
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while back I added code to debug this kind of hash mismatches for Cargo builds. It should be part of the output of the build process (at the end).

It would be great if these build outputs which got different `depsSha256` hashes would be posted, so that we could compare and see exactly what has changed.
