From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Fri, 03 Nov 2017 08:14:59 +0000
Message-ID: <30192.c341642417@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-341642417
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr why do we need to make that change to the paths in nix db? If the logic behind enabling ZFS was correct, it seems weird we'd need to do anything special for the test to work.
