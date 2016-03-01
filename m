From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not possible to build go1.6 because the go1.5 package is not laid out correctly
Date: Tue, 01 Mar 2016 21:30:43 +0000
Message-ID: <13606.c190913623@nixpkgs.nixlore.dev>
In-Reply-To: <13606@nixpkgs.nixlore.dev>
References: <13606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13606#issuecomment-190913623
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Arch:

```
$ ls -al /usr/lib/go

total 172
drwxr-xr-x   6 root root   4096 Feb 18 10:59 .
drwxr-xr-x 207 root root 143360 Mar  1 11:09 ..
drwxr-xr-x   3 root root   4096 Dec  3 13:45 lib
drwxr-xr-x   6 root root   4096 Feb 16 10:13 pkg
drwxr-xr-x   3 root root   4096 Dec  3 13:54 site
drwxr-xr-x  44 root root   4096 Feb 18 10:59 src
lrwxrwxrwx   1 root root      8 Feb 17 21:39 bin -> /usr/bin
lrwxrwxrwx   1 root root     17 Feb 17 21:39 doc -> /usr/share/go/doc
-rw-r--r--   1 root root   1150 Feb 17 21:39 favicon.ico
-rw-r--r--   1 root root      5 Feb 17 21:39 VERSION
```

So they sorta cheat to get the binaries under the lib dir as well...
