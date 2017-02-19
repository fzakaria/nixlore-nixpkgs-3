From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: nvidia-settings can't find libXv.so.1 and dbus error
Date: Sun, 19 Feb 2017 08:55:07 +0000
Message-ID: <22983.c280905323@nixpkgs.nixlore.dev>
In-Reply-To: <22983@nixpkgs.nixlore.dev>
References: <22983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22983#issuecomment-280905323
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, they use dlopen for some reason! Fixed in https://github.com/NixOS/nixpkgs/commit/362ef377c8e5314902c313fbc1d40efabd0c9406.

BTW, could you help in testing https://github.com/NixOS/nixpkgs/pull/22666?
