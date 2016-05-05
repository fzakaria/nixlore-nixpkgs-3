From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 3.8 fails to build on OS X 10.11
Date: Thu, 05 May 2016 22:34:02 +0000
Message-ID: <14542.c217299376@nixpkgs.nixlore.dev>
In-Reply-To: <14542@nixpkgs.nixlore.dev>
References: <14542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14542#issuecomment-217299376
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
<nixpkgs>/pkgs/development/compilers/llvm$ grep -sr 0i7iyzk024krda5spfpfi8jksh83yp3bxqkal0xp76ffi11bszrm
3.7/libc++/default.nix:  src = fetch "libcxx" "0i7iyzk024krda5spfpfi8jksh83yp3bxqkal0xp76ffi11bszrm";
3.8/libc++/default.nix:  src = fetch "libcxx" "0i7iyzk024krda5spfpfi8jksh83yp3bxqkal0xp76ffi11bszrm";
```
Copy/paste symdrome?
