From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 22 Nov 2018 09:21:47 +0000
Message-ID: <50900.c440964976@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-440964976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=8b856a51-cb63-4a6f-ae45-c053f56e96fb)

Attempted: pythonPackages.drmaa, python3Packages.drmaa

Partial log (click to expand)
```
Successfully installed drmaa-0.7.9
/build/drmaa-0.7.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7nvdjyvc7q51d4q6y8djrs7dpvv7b7jj-python3.7-drmaa-0.7.9
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nvdjyvc7q51d4q6y8djrs7dpvv7b7jj-python3.7-drmaa-0.7.9/lib
patching script interpreter paths in /nix/store/7nvdjyvc7q51d4q6y8djrs7dpvv7b7jj-python3.7-drmaa-0.7.9
checking for references to /build in /nix/store/7nvdjyvc7q51d4q6y8djrs7dpvv7b7jj-python3.7-drmaa-0.7.9...
/nix/store/m91pb50xzr117d55517w864k2iv9hy8i-python2.7-drmaa-0.7.9
/nix/store/7nvdjyvc7q51d4q6y8djrs7dpvv7b7jj-python3.7-drmaa-0.7.9
```
