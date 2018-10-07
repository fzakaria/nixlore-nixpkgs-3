From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Adding a /opt symlink for easier installation of non-free, closed-source packages
Date: Sun, 07 Oct 2018 18:52:18 +0000
Message-ID: <47997.c427677272@nixpkgs.nixlore.dev>
In-Reply-To: <47997@nixpkgs.nixlore.dev>
References: <47997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47997#issuecomment-427677272
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be that brcupsconfpt1 is then calling 64bit executables, passing LD_PRELOAD to them.
Wrap them to unset LD_PRELOAD, probably.
