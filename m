From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-managers: Use a black BG as fallback
Date: Wed, 31 May 2017 11:27:31 +0000
Message-ID: <25101.c305162659@nixpkgs.nixlore.dev>
In-Reply-To: <25101@nixpkgs.nixlore.dev>
References: <25101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25101#issuecomment-305162659
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 Why shouldn't we be able to remove the `feh` dependency? This seems to be the only module referencing `feh` and we could simply drop it (bad solution) or replace it with `xsetroot` (better) - But as noted above I don't think there would be a real benefit anyway.
