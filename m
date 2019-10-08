From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Gnome 3.34.1
Date: Tue, 08 Oct 2019 13:24:17 +0000
Message-ID: <70705.c539511508@nixpkgs.nixlore.dev>
In-Reply-To: <70705@nixpkgs.nixlore.dev>
References: <70705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70705#issuecomment-539511508
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the zero releases tend have a few issues :/

Built everything (and a large part of the reverse dependencies). Think this is good to go tbh.

- moved `evince` back to tarball as they now contain meson
- removed gio-unix ld flag from gnome-terminal as that's fixed upstream
- ran up a VM to check that gdm/gnome-session works correctly
