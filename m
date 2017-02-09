From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Adding support for Hungarian language
Date: Thu, 09 Feb 2017 16:18:36 +0000
Message-ID: <22535.c278691058@nixpkgs.nixlore.dev>
In-Reply-To: <22535@nixpkgs.nixlore.dev>
References: <22535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22535#issuecomment-278691058
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Debian the [localization package](https://packages.debian.org/sid/libreoffice-l10n-hu)s are a few MBs each, even if you count in some dictionary-like packages.  However, the help packages are big, so making them installable separately and per-language would make more sense.  (Similarly, splitting the suit like "base", "draw", etc. would make sense, but that would probably take lots of effort.)
