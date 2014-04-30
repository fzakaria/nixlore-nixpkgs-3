From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Allow setting the boot root explicitly
Date: Wed, 30 Apr 2014 20:42:20 +0000
Message-ID: <2456.c41847687@nixpkgs.nixlore.dev>
In-Reply-To: <2456@nixpkgs.nixlore.dev>
References: <2456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41847687
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Still, install-grub should be able to figure this out automatically, right? I.e., see that /boot is a subvolume (or bind mount), and then take the absolute path on the parent volume.
