From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: split gnome3 and gnome2 deps
Date: Fri, 06 Dec 2019 01:13:37 +0000
Message-ID: <73407.c562389058@nixpkgs.nixlore.dev>
In-Reply-To: <73407@nixpkgs.nixlore.dev>
References: <73407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73407#issuecomment-562389058
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've test ghidra-bin without gnome2 but GUI doesnt work. I'm wondering: with only 2 leaf packages depending on openjdk11 maybe I could try to remove totally gnome2 deps while trying to make ghidra work?
