From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: do not wrap efi capsule
Date: Wed, 29 Aug 2018 09:48:00 +0000
Message-ID: <45719.c416893827@nixpkgs.nixlore.dev>
In-Reply-To: <45719@nixpkgs.nixlore.dev>
References: <45719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45719#issuecomment-416893827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I recall correctly, EFI uses FAT or something so executable bit probably should not be needed. Maybe @superm1 will know for sure.
