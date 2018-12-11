From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: fix inverted assertion
Date: Tue, 11 Dec 2018 22:57:03 +0000
Message-ID: <51836.c446394650@nixpkgs.nixlore.dev>
In-Reply-To: <51836@nixpkgs.nixlore.dev>
References: <51836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51836#issuecomment-446394650
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is I haven't touched any configuration regarding gdm (`grep -nr gdm .`) and currently running on X11 so I'm guessing the assertion should also check if `gdm.enable = true`? 

Currently using lightdm as my display manager.
