From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old GStreamer
Date: Sat, 20 Jun 2020 20:24:18 +0000
Message-ID: <39975.c647041786@nixpkgs.nixlore.dev>
In-Reply-To: <39975@nixpkgs.nixlore.dev>
References: <39975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39975#issuecomment-647041786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of these are false positives. Only vivaldi, ~~thunderbird-bin~~, xfce4-volumed, qt4, wxwidgets and swfdec still depend on the old gstreamer and they can probably build without it too.
