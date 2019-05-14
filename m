From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Tue, 14 May 2019 07:04:05 +0000
Message-ID: <60539.c492105827@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-492105827
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and disabled shared library build on Darwin. @Lassulus could you trigger @GrahamcOfBorg 's darwin build to confirm everything is ok? Thank you!

>  I think it’s not so bad idea to move shared libs to separate package, for example with ‘libsolidity’ name. We can set Linux only target for it.

Maybe we should ask upstream to provide official support of shared library build (to provide a way to use the compiler as a library). I can ping you when I open an upstream issue.
