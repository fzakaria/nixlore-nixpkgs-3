From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-watcher 0.9.0 broken in macOS
Date: Mon, 18 Feb 2019 15:35:58 +0000
Message-ID: <55991.c464778044@nixpkgs.nixlore.dev>
In-Reply-To: <55991@nixpkgs.nixlore.dev>
References: <55991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55991#issuecomment-464778044
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dgarzon I did not run into this issue myself, but @LnL7 was able to reproduce when he tried it out. The only difference I can think of is that I have Xcode CLI tools installed and he did not. I attempted #55582 which forces bazel to use our tools, but it did not seem to work! See discussion over on IRC [here](https://logs.nix.samueldr.com/nixos/2019-02-11#1950916;).
