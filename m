From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Tue, 16 Aug 2016 11:50:58 +0000
Message-ID: <12895.c240079738@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-240079738
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably revert this: https://github.com/NixOS/nixpkgs/commit/24835df32201c22a4d9d8e18042260aefeb78002#diff-28b34304a6a1909783145800909b90df

Maybe even https://github.com/NixOS/nixpkgs/commit/60a0bb7f66fd51a5b935ed50f8f39a34a5fc55cc#diff-28b34304a6a1909783145800909b90df with a low priority for wineWow?
