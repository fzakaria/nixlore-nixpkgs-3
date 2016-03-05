From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation is misleading w.r.t. `propagatedBuildInputs`
Date: Sat, 05 Mar 2016 18:11:49 +0000
Message-ID: <13686.c192700387@nixpkgs.nixlore.dev>
In-Reply-To: <13686@nixpkgs.nixlore.dev>
References: <13686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13686#issuecomment-192700387
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All library functions should be documented. Not only what they do but how they are allowed to be used in nixpkgs. Just found that the toplevel attr clang is a wrapper and therefore the include paths isn't availible when a package includes just clang, so one then needs to call llvmPackages.clang-unwrapped. I think that should be the other way around for non-applications like clang.
