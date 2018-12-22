From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sat, 22 Dec 2018 14:16:45 +0000
Message-ID: <52419.c449573571@nixpkgs.nixlore.dev>
In-Reply-To: <52419@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#issuecomment-449573571
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like the Insiders build works now, though the stable build is now broken, `ldd` seems to be showing everything got patched and `code --verbose` shows nothing. Gonna look at it again when I have more time.

Actually, I think I just botched both.
