From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-install cannot run unattended because interactive passwd
Date: Wed, 30 Mar 2016 08:16:03 +0000
Message-ID: <14312.c203313819@nixpkgs.nixlore.dev>
In-Reply-To: <14312@nixpkgs.nixlore.dev>
References: <14312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14312#issuecomment-203313819
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, true, I see that condition. And I would assume in your case you want `mutableUsers = false;` which also switches off the `passwd` call.
