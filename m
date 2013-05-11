From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Sat, 11 May 2013 11:13:52 +0000
Message-ID: <441.c17758217@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17758217
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kde 4.10 does use/need udisks2
https://bugs.kde.org/show_bug.cgi?id=310335

So I wonder what would be the best way for the nixos kde4 module to choose udisks/udisks2 based on the chosen kde version (by manual override in nixpkgs).
