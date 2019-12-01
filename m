From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: add support for gstreamer plugin
Date: Sun, 01 Dec 2019 18:17:02 +0000
Message-ID: <65835.c560139326@nixpkgs.nixlore.dev>
In-Reply-To: <65835@nixpkgs.nixlore.dev>
References: <65835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65835#issuecomment-560139326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will only have an effect on the binary, not the library. The codecs will need to be provided through a patch like in https://github.com/NixOS/nixpkgs/pull/57619. See https://nixos.org/nixpkgs/manual/#sec-language-gnome for more information.
