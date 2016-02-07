From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darcs-to-git fails to build
Date: Sun, 07 Feb 2016 23:32:35 +0000
Message-ID: <12870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12870
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:  fresh `closure-size`.
```
these derivations will be built:
  /nix/store/ixcj2d2a4sx33v0v91hpdyiy0fzg106n-darcs-to-git-0.2git.drv
building path(s) ‘/nix/store/vy4g67wz6x65r8b94kg9ykiqb3g7p82r-darcs-to-git-0.2git’
unpacking sources
unpacking source archive /nix/store/0adwqf27pq9zq1mfk3hmc2ikacahbdc1-darcs-to-git-58a5593
source root is darcs-to-git-58a5593
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
running tests
Repository initialized.
Adding 'new_file1'
Finished recording patch 'c1'
Adding 'new_file2'
Finished recording patch 'c2'
Moved: new_file2 to: only_one_file
Finished recording patch 'c3'
/nix/store/86wnj7rhvyrnd993zc8kjz523hjwiipw-ruby-2.2.3-p0/lib/ruby/2.2.0/rubygems/core_ext/kernel_require.rb:54:in `require': cannot load such file -- iconv (LoadError)
        from /nix/store/86wnj7rhvyrnd993zc8kjz523hjwiipw-ruby-2.2.3-p0/lib/ruby/2.2.0/rubygems/core_ext/kernel_require.rb:54:in `require'
        from /tmp/nix-build-darcs-to-git-0.2git.drv-0/darcs-to-git-58a5593/darcs-to-git:32:in `<main>'
builder for ‘/nix/store/ixcj2d2a4sx33v0v91hpdyiy0fzg106n-darcs-to-git-0.2git.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12870
