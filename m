From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: package coreclr (from git)
Date: Wed, 24 Jun 2015 13:47:10 +0000
Message-ID: <8485.c114872751@nixpkgs.nixlore.dev>
In-Reply-To: <8485@nixpkgs.nixlore.dev>
References: <8485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8485#issuecomment-114872751
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that all I need to do?

`nix-build --option build-use-chroot true -A coreclr`
