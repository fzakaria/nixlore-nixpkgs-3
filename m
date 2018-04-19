From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-panel searches wrong directories for plugins
Date: Thu, 19 Apr 2018 20:07:40 +0000
Message-ID: <39068.c382864640@nixpkgs.nixlore.dev>
In-Reply-To: <39068@nixpkgs.nixlore.dev>
References: <39068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39068#issuecomment-382864640
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And there should be symlinks for plugin desktop files. But there are seemingly none - at least on my VM. I'm provisioning NixOS on my laptop now, will report ASAP about symlinks in `DATADIR`.

If there are none, we have a bug in environment build system.
