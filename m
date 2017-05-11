From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Thu, 11 May 2017 13:36:01 +0000
Message-ID: <25023.c300791104@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-300791104
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't be able to work on this (or NixOS at all) much until my exams finish (end of May) but just as a heads up: I wanted to solve this by adding a system-wide configuration file at `/etc/X11/Xresources` and populating it from `services.xserver.dpi`.
