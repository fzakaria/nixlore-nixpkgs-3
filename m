From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers: private networking broken with linux 4.14 and systemd 238
Date: Wed, 04 Apr 2018 09:43:15 +0000
Message-ID: <38341.c378542617@nixpkgs.nixlore.dev>
In-Reply-To: <38341@nixpkgs.nixlore.dev>
References: <38341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38341#issuecomment-378542617
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a proposed fix in systemd/systemd#8633 (not yet merged).
I just tested it on NixOS - seems to fix this issue.
Will make a PR for nixos/systemd when the fix is merged upstream.
