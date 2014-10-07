From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang wrapper depends unnecessarily on gcc
Date: Tue, 07 Oct 2014 12:52:18 +0000
Message-ID: <4411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4411
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In its builder, there's a command saying "Need libgcc until the llvm compiler-rt library is complete". It's from @shlevy in 2011, so I'm inclined to think it's out of date and that the dependency on gcc is spurious. Is that true?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4411
