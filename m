From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sat, 11 Apr 2020 21:07:35 +0000
Message-ID: <53901.c612513801@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-612513801
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I submitted a PR for testing `systemd-boot`, which required fixing some issues with installing the bootloader in the testing environment. It might prove useful for testing secure boot as well.

(edit: forgot link: https://github.com/NixOS/nixpkgs/pull/85029)
