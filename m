From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] selenium: 2.52.0 -> 3.6.0
Date: Thu, 02 Nov 2017 03:15:12 +0000
Message-ID: <31114.c341306109@nixpkgs.nixlore.dev>
In-Reply-To: <31114@nixpkgs.nixlore.dev>
References: <31114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31114#issuecomment-341306109
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you move both of these to `../development/python-modules` and use `callPackage`? We're trying to move away from having a bunch of package definitions in the top-level python file.
