From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "failed to remove /lib /lib64" when rebuild
Date: Sun, 09 Feb 2020 21:01:25 +0000
Message-ID: <79439.c583892788@nixpkgs.nixlore.dev>
In-Reply-To: <79439@nixpkgs.nixlore.dev>
References: <79439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79439#issuecomment-583892788
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is now in `nixos-unstable` and I don't get the error message anymore.

@Synthetica9 that's strange, though the kernel panic should definitely be unrelated to this issue (must be caused by something else later in the activation script (`/run/current-system/activate`)).
