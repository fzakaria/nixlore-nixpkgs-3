From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serd: 0.30.0 -> 0.30.2
Date: Sun, 08 Dec 2019 10:21:40 +0000
Message-ID: <72658.c562931820@nixpkgs.nixlore.dev>
In-Reply-To: <72658@nixpkgs.nixlore.dev>
References: <72658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72658#issuecomment-562931820
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error:
```
error: Please use libsForQt5.phonon-backend-gstreamer, as Qt4 support in this package has been removed.
(use '--show-trace' to show detailed location information)
nix eval --json (import /nix/store/cynn8qaxd354bwxn6dqxlvz7wg6j810b-nix-review-2.1.0/lib/python3.7/site-packages/nix_review/nix/evalAttrs.nix /tmp/tmpwie3clul) failed to run, /tmp/tmpwie3clul was stored inspection
https://github.com/NixOS/nixpkgs/pull/72658 failed to build
```
