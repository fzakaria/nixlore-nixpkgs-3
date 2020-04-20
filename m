From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt does not compile on i686
Date: Mon, 20 Apr 2020 18:25:03 +0000
Message-ID: <85622.c616730348@nixpkgs.nixlore.dev>
In-Reply-To: <85622@nixpkgs.nixlore.dev>
References: <85622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85622#issuecomment-616730348
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! I bet it was auto-detecting `x86_64` and that gave it something to build, but now the correct arch is manually specified.
