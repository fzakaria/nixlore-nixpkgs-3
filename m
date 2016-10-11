From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tar references gzip out of the path.
Date: Tue, 11 Oct 2016 13:30:34 +0000
Message-ID: <13783.c252916821@nixpkgs.nixlore.dev>
In-Reply-To: <13783@nixpkgs.nixlore.dev>
References: <13783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13783#issuecomment-252916821
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are lot of `substituteInPlace` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/mesos/default.nix for programs like `scp`, `gzip`, `tar`, `unzip` ....
Do you suggest to replace all of `substituteInPlace` in sources and provide all referenced programs with `$PATH`?
