From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: cross-build
Date: Tue, 08 Jan 2019 23:18:12 +0000
Message-ID: <51831.c452487182@nixpkgs.nixlore.dev>
In-Reply-To: <51831@nixpkgs.nixlore.dev>
References: <51831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51831#issuecomment-452487182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would happen automatically if radare2's pkgconfig file would define a dependency on the libraries, i.e. add include paths.
