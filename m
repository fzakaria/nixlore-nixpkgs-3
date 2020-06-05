From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Issue with creating autostart
Date: Fri, 05 Jun 2020 00:50:37 +0000
Message-ID: <43108.c639194544@nixpkgs.nixlore.dev>
In-Reply-To: <43108@nixpkgs.nixlore.dev>
References: <43108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43108#issuecomment-639194544
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It creates a symlink to the store instead of copying in the .desktop file and then modifying that.
