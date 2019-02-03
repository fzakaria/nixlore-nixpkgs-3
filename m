From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sun, 03 Feb 2019 13:32:47 +0000
Message-ID: <50234.c460052063@nixpkgs.nixlore.dev>
In-Reply-To: <50234@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#issuecomment-460052063
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it didn't work with `sudo`, but it does with `su`. Weird.

Anyways, it works and picks up the subvolume with tabs and spaces :) Thanks for working on this!
