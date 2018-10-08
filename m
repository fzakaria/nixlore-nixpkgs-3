From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreswan: use /etc/ipsec.conf as config
Date: Mon, 08 Oct 2018 05:51:51 +0000
Message-ID: <48029.c427727423@nixpkgs.nixlore.dev>
In-Reply-To: <48029@nixpkgs.nixlore.dev>
References: <48029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48029#issuecomment-427727423
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you can use `restartTriggers` for this: https://github.com/NixOS/nixpkgs/search?q=restartTriggers&unscoped_q=restartTriggers
