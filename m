From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq_8_10 broken on darwin
Date: Thu, 03 Oct 2019 08:05:11 +0000
Message-ID: <66217.c537835605@nixpkgs.nixlore.dev>
In-Reply-To: <66217@nixpkgs.nixlore.dev>
References: <66217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66217#issuecomment-537835605
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in the build system of gtk+-3.0 at 3.24.10. It has been fixed in 3.24.11. See discussion there: https://github.com/garrigue/lablgtk/issues/82

However, there is an other bug of the build system at 3.24.11. This one affects all platforms: https://gitlab.gnome.org/GNOME/gtk/issues/2136
