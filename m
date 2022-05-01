From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider lld as linker on ELF (Linux)
Date: Sun, 01 May 2022 15:54:46 +0000
Message-ID: <27951.c1114270545@nixpkgs.nixlore.dev>
In-Reply-To: <27951@nixpkgs.nixlore.dev>
References: <27951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27951#issuecomment-1114270545
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be done using the `linker` field of the platform config, which is also set by `useLLVM = true` and `pkgsLLVM`. I think we are done here!
