From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: add runtime dependency on gnome3.keyring
Date: Tue, 01 May 2018 09:10:38 +0000
Message-ID: <39091.c385630679@nixpkgs.nixlore.dev>
In-Reply-To: <39091@nixpkgs.nixlore.dev>
References: <39091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39091#issuecomment-385630679
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes in principle, but it's not that easy.  Apart from the source file having moved, there have been other significant changes in the expression, including change of build system to meson...
