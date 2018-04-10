From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 11:39:33 +0000
Message-ID: <37462.c380068435@nixpkgs.nixlore.dev>
In-Reply-To: <37462@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#issuecomment-380068435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37462&attempt_id=db2f7be5-5c97-4a9d-8d0e-451249c5d7e8)

Attempted: python2.pkgs.progressbar231, python2.pkgs.progressbar33, python3.pkgs.progressbar33, python2.pkgs.bitmath, python3.pkgs.bitmath

Partial log (click to expand)
```
listdir: symbolic links in tree are followed ... ok
test_listdir_symlinks_follow_relpath_false (tests.test_file_size.TestFileSize)
listdir: symlinks followed, absolute paths are returned ... ok
test_listdir_symlinks_nofollow (tests.test_file_size.TestFileSize)
listdir: symbolic links in tree not followed ... ok

----------------------------------------------------------------------
Ran 211 tests in 0.184s

OK
```
