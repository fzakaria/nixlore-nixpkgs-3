From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Wed, 22 Nov 2017 21:30:29 +0000
Message-ID: <27344.c346478439@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-346478439
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I rebased this to include copumpkins hupper fix, removing the need for my commit. Also nice because it reduces the rebuild impact.

nox-review passes on darwin and NixOS.
