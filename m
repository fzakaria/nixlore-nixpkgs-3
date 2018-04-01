From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.21 -> 0.9.22
Date: Sun, 01 Apr 2018 08:56:33 +0000
Message-ID: <38289.c377772857@nixpkgs.nixlore.dev>
In-Reply-To: <38289@nixpkgs.nixlore.dev>
References: <38289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38289#issuecomment-377772857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build broke on darwin, apparently.  It works on master: https://hydra.nixos.org/job/nixpkgs/trunk/lmdb.x86_64-darwin
