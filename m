From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 will not power off on Ryzen 1700x
Date: Thu, 30 Apr 2020 14:58:04 +0000
Message-ID: <86360.c621908041@nixpkgs.nixlore.dev>
In-Reply-To: <86360@nixpkgs.nixlore.dev>
References: <86360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86360#issuecomment-621908041
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to `linuxPackages_latest` fixed this for me.

What is the best place to document these kind of hardware quirks? I assume Zen1/Zen2 is often used by NixOS'ers.   NixOS wiki? or the manual?
