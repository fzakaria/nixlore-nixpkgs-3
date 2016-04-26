From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 45.0.2 -> 46.0
Date: Tue, 26 Apr 2016 14:22:34 +0000
Message-ID: <15008.c214761650@nixpkgs.nixlore.dev>
In-Reply-To: <15008@nixpkgs.nixlore.dev>
References: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008#issuecomment-214761650
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has `gtk2/libmozgtk.so` linking to GTK+2 and `libmozgtk.so` linking to GTK+3. GTK+3 is used by default. I don't know how to use GTK+2 version.
