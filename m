From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-image: switch to use the common make-disk-image.nix
Date: Mon, 24 Apr 2017 18:39:00 +0000
Message-ID: <25165.c296784823@nixpkgs.nixlore.dev>
In-Reply-To: <25165@nixpkgs.nixlore.dev>
References: <25165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25165#issuecomment-296784823
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I pushed a new revision that produces image files that look like this:

```
$ ls -al /nix/store/6msxcn03mq04cwphck3hrc6yjakdgz60-google-compute-image
total 222466
dr-xr-xr-x    2 root root           3 Jan  1  1970 .
drwxrwxr-t 3724 root nixbld     12994 Apr 24 18:37 ..
-r--r--r--    1 root root   234839949 Jan  1  1970 nixos-image-17.09.git.72387fb-x86_64-linux.tar.gz
```

Does that seem reasonable?
