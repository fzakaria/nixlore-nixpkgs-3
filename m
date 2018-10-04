From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 18:36:22 +0000
Message-ID: <47697.c427125349@nixpkgs.nixlore.dev>
In-Reply-To: <47697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#issuecomment-427125349
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm not sure what "O(n)-space nix copy" would mean here.

I mean there is a range of Nix versions that wants to download and hash in memory — these versions benefit a lot from having swap.

> interactive use of parted

More or less similar to fdisk, but uses long-form commands.
