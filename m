From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: bump 2.9.0 -> 2.9.1 (CVE-2013-1969)
Date: Sun, 10 Nov 2013 20:56:30 +0000
Message-ID: <1199.c28160465@nixpkgs.nixlore.dev>
In-Reply-To: <1199@nixpkgs.nixlore.dev>
References: <1199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1199#issuecomment-28160465
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `libxml2Python` with
```
/nix/store/dz9pvnjmvnhikfwyf624zzkj3cv7mbqi-coreutils-8.21/bin/install: cannot create regular file '/nix/store/1i5rd0mp4x57gzjii9z2pg3mjgzj95q6-python-2.7.5/lib/python2.7/site-packages/drv_libxml2.py': Permission denied
/nix/store/dz9pvnjmvnhikfwyf624zzkj3cv7mbqi-coreutils-8.21/bin/install: cannot create regular file '/nix/store/1i5rd0mp4x57gzjii9z2pg3mjgzj95q6-python-2.7.5/lib/python2.7/site-packages/libxml2.py': Permission denied
make[5]: *** [install-dist_pythonDATA] Error 1
```
