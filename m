From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Tue, 12 Mar 2019 07:39:46 +0000
Message-ID: <57120.c471889919@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471889919
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installing clang with nix-env -i clang and trying clang -v executableTest.c -o executableTest works because in this case clang uses the system linker of macOS.
This is strange as it is not a pure environment.

That's probably also an issue right? Can somebody reproduce this problem?
