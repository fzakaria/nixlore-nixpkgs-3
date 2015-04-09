From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: update 1.9.1 -> 1.10-git-20150222
Date: Thu, 09 Apr 2015 00:32:12 +0000
Message-ID: <6997.c91077649@nixpkgs.nixlore.dev>
In-Reply-To: <6997@nixpkgs.nixlore.dev>
References: <6997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6997#issuecomment-91077649
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem from #6008 is still there:
autoreconf: running: intltoolize --automake --copy --force
Can't exec "intltoolize": No such file or directory at /nix/store/njr9a876l3p13ylj0vs8kbxc4lq6v5jj-autoconf-2.69/share/autoconf/Autom4te/FileUtils.pm line 345.
autoreconf: failed to run intltoolize: No such file or directory
autoreconf: autopoint is needed because this package uses Gettext
builder for ‘/nix/store/lf3zb7z8vryilzjz8ykg7mm97b8gk382-redshift-1.10-git-20150222.drv’ failed with exit code 1
error: build of ‘/nix/store/lf3zb7z8vryilzjz8ykg7mm97b8gk382-redshift-1.10-git-20150222.drv’ failed
