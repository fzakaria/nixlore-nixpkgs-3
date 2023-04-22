From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Sat, 22 Apr 2023 15:08:06 +0000
Message-ID: <41180.c1518682209@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1518682209
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `systemd-makefs@` doesn't have `util-linux` and `fsPackages` on `$PATH`.
