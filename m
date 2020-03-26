From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Thu, 26 Mar 2020 19:32:50 +0000
Message-ID: <83336.c604640104@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#issuecomment-604640104
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why doesn't your makefile do what is done in `postInstall`? I could see if I could find a project that does exactly this as an example.

GLib provides https://gitlab.gnome.org/GNOME/glib/-/blob/master/m4macros/gsettings.m4, but you 'd need to use autotools. In that case I would really just recommend using meson.
