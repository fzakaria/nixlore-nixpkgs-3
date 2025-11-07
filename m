From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Fri, 07 Nov 2025 06:49:27 +0000
Message-ID: <74281.c3500999944@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-3500999944
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tillerino The error message there could be clearer. The reason for it is because systemd initrd does password reuse by default, so enabling the option doesn't do anything.
