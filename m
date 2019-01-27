From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.2.1 -> 1.2.3
Date: Sun, 27 Jan 2019 23:15:59 +0000
Message-ID: <53425.c457963559@nixpkgs.nixlore.dev>
In-Reply-To: <53425@nixpkgs.nixlore.dev>
References: <53425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53425#issuecomment-457963559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, gnome-software is what I was concerned about.

Plug-ins should work fine, as the `plugin_dir` meson variable is used in for locating the plug-ins at runtime as well.

I fixed the location of the `fwupd-tests.conf` so hopefully this is ready now.
