From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: Fix all plugins to use gnome3 and gtk3, like nm-applet does
Date: Tue, 20 May 2014 19:48:36 +0000
Message-ID: <2708.c43674041@nixpkgs.nixlore.dev>
In-Reply-To: <2708@nixpkgs.nixlore.dev>
References: <2708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2708#issuecomment-43674041
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well based on the fact that network-manager-applet which is the only package using them, is built with gtk3, and also links to gtk3, based on output from ldd, i think it does not break anything.
