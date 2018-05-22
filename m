From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't be used to cross-build packages.
Date: Tue, 22 May 2018 19:32:49 +0000
Message-ID: <40934.c391113545@nixpkgs.nixlore.dev>
In-Reply-To: <40934@nixpkgs.nixlore.dev>
References: <40934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40934#issuecomment-391113545
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the work just needs to be done. This is exactly what https://github.com/NixOS/nixpkgs/issues/36867 was supposed to track, haha. You have a change making cross compil*ed* LLVM use `buildPackages.llvm` for the table gen thing? I'd like to apply that first, even though it's technically unrelated.
