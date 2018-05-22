From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flex does not install libfl.{a,so}
Date: Tue, 22 May 2018 12:47:11 +0000
Message-ID: <40918.c390976993@nixpkgs.nixlore.dev>
In-Reply-To: <40918@nixpkgs.nixlore.dev>
References: <40918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40918#issuecomment-390976993
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... `nix-build -A flex` only complains that it couldn't find a `default.nix` file:

```
error: getting status of '/afs/info.uni-karlsruhe.de/user/sgraf/default.nix': No such file or directory
```
