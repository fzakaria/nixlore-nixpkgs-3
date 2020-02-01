From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.btrfs.autoScrub: running scrub prevents system shutdown
Date: Sat, 01 Feb 2020 22:48:44 +0000
Message-ID: <79017.c581077381@nixpkgs.nixlore.dev>
In-Reply-To: <79017@nixpkgs.nixlore.dev>
References: <79017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79017#issuecomment-581077381
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `RemainAfterExit` really needed with `-B` ?
Also cancel does not accept `-B`.
