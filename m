From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak TLS/SSL (gnutls) problem?
Date: Fri, 03 Jan 2020 21:25:52 +0000
Message-ID: <76884.c570703002@nixpkgs.nixlore.dev>
In-Reply-To: <76884@nixpkgs.nixlore.dev>
References: <76884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76884#issuecomment-570703002
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

export XDG_DATA_DIRS = 
export LD_LIBRARY_PATH =
export GIO_EXTRA_MODULES =
Don't solve this problem.
Maybe filesystem=host on flatpak manifest is source of problem?
