From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Fri, 13 May 2022 13:14:10 +0000
Message-ID: <88789.c1126044063@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#issuecomment-1126044063
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puckipedia I've merged the latest `nixos-unstable` branch into `plymouth-fixes`: https://github.com/ners/nixpkgs/commit/4620d130bf9566b6a7606f04bf38498a7600695f
Feel free to grab that commit to resolve the merge conflicts.
I've tested out the branch with https://github.com/NixOS/nixpkgs/pull/164943 enabled, but haven't managed to get a Plymouth prompt to show up.
