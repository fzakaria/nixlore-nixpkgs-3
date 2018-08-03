From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: packettracer: init at 7.1.1
Date: Fri, 03 Aug 2018 20:07:33 +0000
Message-ID: <38305.c410362637@nixpkgs.nixlore.dev>
In-Reply-To: <38305@nixpkgs.nixlore.dev>
References: <38305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38305#issuecomment-410362637
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the standard phases instead of declaring your own builder. See https://nixos.org/nixpkgs/manual/#chap-stdenv
