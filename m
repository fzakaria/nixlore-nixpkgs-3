From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Wed, 22 Apr 2020 15:40:27 +0000
Message-ID: <85707.c617857306@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617857306
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised I should probably test on libinput master and ... it's fixed in master. Commit (from bisect): wayland-project/libinput@19898eb2, issue [#424](https://gitlab.freedesktop.org/libinput/libinput/-/issues/424), pr [!384](https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/384). It's in release 1.15.2. `master` has version 1.15.3, and `staging` has version 1.15.4.
