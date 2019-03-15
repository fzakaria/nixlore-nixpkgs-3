From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: use buildPackages.perl to avoid cycle in llvm-based stdenv
Date: Fri, 15 Mar 2019 08:19:40 +0000
Message-ID: <57645.c473197454@nixpkgs.nixlore.dev>
In-Reply-To: <57645@nixpkgs.nixlore.dev>
References: <57645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57645#issuecomment-473197454
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: `e2fsprogs` → `libarchive` → `cmake`
