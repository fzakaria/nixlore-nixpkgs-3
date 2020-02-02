From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27Packages.sqlmap: 1.3.12 -> 1.4
Date: Sun, 02 Feb 2020 17:22:53 +0000
Message-ID: <78836.c581157132@nixpkgs.nixlore.dev>
In-Reply-To: <78836@nixpkgs.nixlore.dev>
References: <78836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78836#issuecomment-581157132
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone wants to fix this, libmagic.so.1 is found in the `file` package. The source needs to be patch to look for `${file}/lib/libmagic.so.1`
