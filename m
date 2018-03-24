From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Sat, 24 Mar 2018 19:29:07 +0000
Message-ID: <37703.c375918619@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-375918619
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib` is the basic library for GTK that defines the GTK object system (GTK is written in C but it is very object-oriented), wrappers for things like input-output (I think GIO did not get separated from `glib`), timers, etc.

If it is unclear what breaks what, we can either take a patch from some distribution that does patch that, or start with a wrapper and then hope next GNOME release ships a better `glib`
