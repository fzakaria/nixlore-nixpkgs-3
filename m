From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use gcc7?
Date: Sat, 07 Oct 2017 15:38:10 +0000
Message-ID: <30179.c334943979@nixpkgs.nixlore.dev>
In-Reply-To: <30179@nixpkgs.nixlore.dev>
References: <30179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30179#issuecomment-334943979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that says you're on 17.03.  You probably want to `--remove nixos` and then `--add https://nixos.org/channels/nixos-17.09 nixos` (or perhaps `-unstable` instead of `-17.09`).
