From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: add udev rules for Ledger Nano S
Date: Fri, 26 Oct 2018 09:17:11 +0000
Message-ID: <49106.c433343798@nixpkgs.nixlore.dev>
In-Reply-To: <49106@nixpkgs.nixlore.dev>
References: <49106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49106#issuecomment-433343798
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating the udev rule is not much longer than setting the option; maybe it would be better to "just" document this in the wiki (for example) and let people copy the udev rule from the wiki to their conf if they have this hardware. 
By "better" I mean that, for example, each option makes the evaluation time longer for everyone.
