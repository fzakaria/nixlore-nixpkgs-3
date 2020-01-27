From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Mon, 27 Jan 2020 23:36:43 +0000
Message-ID: <75868.c579008060@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-579008060
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with Firefox and Blender using a Radeon RX 590. I've rolled back my nix channel to the last working version I have: b0bbacb5213. I will try bisecting to find the culprit commit.
