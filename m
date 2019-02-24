From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: 0.7 -> 0.8
Date: Sun, 24 Feb 2019 23:43:07 +0000
Message-ID: <56287.c466830658@nixpkgs.nixlore.dev>
In-Reply-To: <56287@nixpkgs.nixlore.dev>
References: <56287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56287#issuecomment-466830658
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on Darwin due to dependency `python-notify` is unrelated to this PR, has been there since at least 2015: https://hydra.nixos.org/job/nixpkgs/trunk/mpdris2.x86_64-darwin/all?page=1
