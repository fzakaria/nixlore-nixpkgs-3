From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: init at 1.4
Date: Sun, 24 Apr 2016 07:19:23 +0000
Message-ID: <14901.c213907054@nixpkgs.nixlore.dev>
In-Reply-To: <14901@nixpkgs.nixlore.dev>
References: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901#issuecomment-213907054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have `/etc/os-release` on NixOS, but the utility doesn't pick it up:

```
$ ./result/bin/lsb_release -a
LSB Version:    n/a
Distributor ID: n/a
Description:    (none)
Release:        n/a
Codename:       n/a
```

But I agree that's a separate issue.
