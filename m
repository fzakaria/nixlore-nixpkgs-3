From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: 0.30.8 -> 0.42.1
Date: Fri, 27 Sep 2019 19:37:13 +0000
Message-ID: <69670.r294525494@nixpkgs.nixlore.dev>
In-Reply-To: <69670@nixpkgs.nixlore.dev>
References: <69670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69670#pullrequestreview-294525494
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs some Qt love
```
$ ./results/moolticute/bin/moolticute --help
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
