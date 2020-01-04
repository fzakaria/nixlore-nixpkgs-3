From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: fix GLib-GIO-ERROR rg.gtk.Settings.FileChooser
Date: Sat, 04 Jan 2020 00:24:22 +0000
Message-ID: <75851.c570737764@nixpkgs.nixlore.dev>
In-Reply-To: <75851@nixpkgs.nixlore.dev>
References: <75851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75851#issuecomment-570737764
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need to prevent double-wrapping, see https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues-double-wrapped.
