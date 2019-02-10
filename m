From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sun, 10 Feb 2019 13:56:43 +0000
Message-ID: <52419.c462135027@nixpkgs.nixlore.dev>
In-Reply-To: <52419@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#issuecomment-462135027
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me, also a crude test of `find -type f -executable -exec ldd "{}" \;` shows all dependencies are found.
