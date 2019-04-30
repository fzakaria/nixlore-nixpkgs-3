From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change default date of nix store to increase compatibility?
Date: Tue, 30 Apr 2019 08:16:30 +0000
Message-ID: <60446.c487858071@nixpkgs.nixlore.dev>
In-Reply-To: <60446@nixpkgs.nixlore.dev>
References: <60446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60446#issuecomment-487858071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use this hook by default: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
