From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Thu, 10 Mar 2016 10:40:19 +0000
Message-ID: <13559.c194785498@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-194785498
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are getting lots of these errors again:

```
machine# building path(s) ‘/nix/store/cy5h6d0swa5c1463dkz3y54aa6821ws3-libxslt-1.1.28.tar.gz’
machine# error checking the existence of http://tarballs.nixos.org/sha256/13029baw9kkyjgr7q3jccw2mz38amq7mmpr5p3bh775qawd1bisz:
machine# curl: (6) name lookup timed out
machine# [...]
```

Does someone know what's happening in there? I know we've had them relatively often in the past.
