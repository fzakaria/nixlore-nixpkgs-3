From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Tue, 06 Dec 2016 16:33:40 +0000
Message-ID: <20941.c265198539@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#issuecomment-265198539
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I currently get the following error when using clang: `: CommandLine Error: Option 'aarch64-ccmp' registered more than once! LLVM ERROR: inconsistency in registered CommandLine options`

Possibly related: https://llvm.org/bugs/show_bug.cgi?id=22952

It might be because it's linking against a .so instead of a .a?
