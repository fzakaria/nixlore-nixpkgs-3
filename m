From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texworks: 0.6.3 -> 0.6.4
Date: Wed, 18 Mar 2020 19:40:00 +0000
Message-ID: <82844.r377179032@nixpkgs.nixlore.dev>
In-Reply-To: <82844@nixpkgs.nixlore.dev>
References: <82844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82844#pullrequestreview-377179032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

needs some qt love

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82844]$ ./results/texworks/bin/texworks --help
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
