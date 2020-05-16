From: "BananchickPasha" <BananchickPasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains rider: backend on .Net Core support
Date: Sat, 16 May 2020 17:33:22 +0000
Message-ID: <86227.c629680843@nixpkgs.nixlore.dev>
In-Reply-To: <86227@nixpkgs.nixlore.dev>
References: <86227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86227#issuecomment-629680843
X-GitHub-Login: BananchickPasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka, please, try to execute dotnet in ``/nix/store/{rider}/rider-2020.1.2/lib/ReSharperHost/linux-x64/dotnet/dotnet``. If it fails, check wether  ``/nix/store/{rider}/rider-2020.1.2/lib/ReSharperHost/linux-x64/dotnet`` is symlink or not.
