From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sun, 25 Jul 2021 23:20:56 +0000
Message-ID: <53901.c886273557@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-886273557
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source would be https://blogs.windows.com/windows-insider/2021/06/28/update-on-windows-11-minimum-system-requirements/

It's true that at the moment you can disable secure boot after installation, and it'll keep running, but I don't think it's especially safe to assume that will still be the case with the final release. I've never seen any statement from MS saying it will be, and I don't think it'd be safe to assume even if I had.
