From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade FreeCAD to qt5, maybe fix seg fault
Date: Sun, 07 Oct 2018 11:53:40 +0000
Message-ID: <47992.c427647405@nixpkgs.nixlore.dev>
In-Reply-To: <47992@nixpkgs.nixlore.dev>
References: <47992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47992#issuecomment-427647405
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of passing in qt5, use ```libsForQt5.callPackage``` instead as it sets up the environment for a qt5 build.
