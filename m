From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Prevent it from searching for packages in / when cross-compiling for Windows
Date: Sat, 29 Apr 2017 11:30:30 +0000
Message-ID: <25319.c298163454@nixpkgs.nixlore.dev>
In-Reply-To: <25319@nixpkgs.nixlore.dev>
References: <25319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25319#issuecomment-298163454
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it is enough of a rebuild to target into staging… GTK2, GTK3, Qt5, Qt4 all depend on CMake, for example.
