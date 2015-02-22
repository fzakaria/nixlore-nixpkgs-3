From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI-booted NixOS keeps at least 2 generations in the boot table
Date: Sun, 22 Feb 2015 17:50:10 +0000
Message-ID: <6175.c75447599@nixpkgs.nixlore.dev>
In-Reply-To: <6175@nixpkgs.nixlore.dev>
References: <6175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6175#issuecomment-75447599
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't delete the current running profile. Excluding it from grub doesn't make any sense since it doesn't solve anything (except from not having an option to boot current system).
