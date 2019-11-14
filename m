From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Thu, 14 Nov 2019 11:14:14 +0000
Message-ID: <70690.c553841963@nixpkgs.nixlore.dev>
In-Reply-To: <70690@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553841963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved the meson fix to meson proper and fully dropped the autotools bit from base.

@NixOS/darwin-maintainers any idea how to fix the [`install_name_tool` issue](https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553704175) for the `gst_all_1.gst-plugins-bad`?
