From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JNI with jdk10 on macOS delegates to system installed jdk
Date: Thu, 11 Oct 2018 06:46:07 +0000
Message-ID: <48197.c428840153@nixpkgs.nixlore.dev>
In-Reply-To: <48197@nixpkgs.nixlore.dev>
References: <48197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48197#issuecomment-428840153
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repro instructions omit building the binary within Nix for convenience, but the same reproes with `nix-shell -p clang jdk10`.
