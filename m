From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC opens two separate windows.
Date: Tue, 12 Apr 2016 07:08:30 +0000
Message-ID: <14610.c208742340@nixpkgs.nixlore.dev>
In-Reply-To: <14610@nixpkgs.nixlore.dev>
References: <14610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14610#issuecomment-208742340
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using /nix/store/chlgr1bdv4yf3aq917vd4ngn9ikmsxpi-vlc-2.2.2, which indeed depends on /nix/store/q3xcjq3rxh9gs6hn0mkmqr82555n684b-qtbase-5.4.2. I updated the bug report.

Apparently I got that version with a unconditional nix-env update. Using nixos.vlc fixes the issue.
(See also https://forum.videolan.org/viewtopic.php?t=124188 for vlc issues with qt5 on ubuntu.)
