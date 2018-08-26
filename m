From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build, 12.2.2 -> 12.2.7
Date: Sun, 26 Aug 2018 12:36:41 +0000
Message-ID: <45645.c416036034@nixpkgs.nixlore.dev>
In-Reply-To: <45645@nixpkgs.nixlore.dev>
References: <45645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45645#issuecomment-416036034
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a long build, likely to time out on ofborg.
Builds locally on `x86_64-linux` and passes `nixos/tests/ceph`.
