From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.btrfs.autoScrub: running scrub prevents system shutdown
Date: Sun, 02 Feb 2020 01:38:52 +0000
Message-ID: <79017.c581087854@nixpkgs.nixlore.dev>
In-Reply-To: <79017@nixpkgs.nixlore.dev>
References: <79017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79017#issuecomment-581087854
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my manpage-in-my-head read `-B` as block device .. not as blocking.... Scrub what I said! `ExecStop` should be enough here I think.

Also I think this is a great thing to add a NixOS VM test for
