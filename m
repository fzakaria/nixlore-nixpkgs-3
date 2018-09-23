From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-interfaces-scripted: fix NixOS/nixops#640
Date: Sun, 23 Sep 2018 08:57:20 +0000
Message-ID: <30994.c423801750@nixpkgs.nixlore.dev>
In-Reply-To: <30994@nixpkgs.nixlore.dev>
References: <30994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30994#issuecomment-423801750
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Time travelling*

In case anyone involved here is still interested in taking a look, this broke the container networking restart test:
https://hydra.nixos.org/build/63112069
