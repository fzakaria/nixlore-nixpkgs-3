From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/activation for users in a nixos-upgrade.service
Date: Tue, 02 Oct 2018 19:10:13 +0000
Message-ID: <47648.c426395122@nixpkgs.nixlore.dev>
In-Reply-To: <47648@nixpkgs.nixlore.dev>
References: <47648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47648#issuecomment-426395122
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, su is run as root here so the setuid bit is not necessary.
