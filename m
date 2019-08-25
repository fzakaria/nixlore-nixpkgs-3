From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bees: Try all findmnt modes in service wrapper
Date: Sun, 25 Aug 2019 05:22:05 +0000
Message-ID: <67411.c524601530@nixpkgs.nixlore.dev>
In-Reply-To: <67411@nixpkgs.nixlore.dev>
References: <67411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67411#issuecomment-524601530
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per [this](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages), i rebuild my system based on your nixpkgs fork's branch.
The beesd service now reliably starts, my volume is mounted at /run/bees/mount/\<UUID\> and also at my usual mountpoint.
