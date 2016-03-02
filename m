From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Wed, 02 Mar 2016 09:26:00 +0000
Message-ID: <12847.c191151315@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-191151315
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 you have to understand where does evolution look for modules. If it's only evolution nix store path, or also all the `XDG_DATA_DIRS`.

Also make sure to always check stdout, stderr and journalctl.
