From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI-booted NixOS keeps at least 2 generations in the boot table
Date: Thu, 05 Feb 2015 15:56:47 +0000
Message-ID: <6175.c73070208@nixpkgs.nixlore.dev>
In-Reply-To: <6175@nixpkgs.nixlore.dev>
References: <6175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6175#issuecomment-73070208
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can not garbage collect the profile that you're currently running. It's active.
