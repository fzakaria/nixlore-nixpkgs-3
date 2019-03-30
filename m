From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 22:24:41 +0000
Message-ID: <58147.c478294443@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478294443
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update.

Building successfully on Darwin with these settings in `/etc/nix/nix.conf`:
```
sandbox = true
extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib
```

Failing on linux. Investigating now, but it looks like a standard issue.
