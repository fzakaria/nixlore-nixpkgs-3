From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Wed, 12 Nov 2014 21:18:06 +0000
Message-ID: <3143.c62795183@nixpkgs.nixlore.dev>
In-Reply-To: <3143@nixpkgs.nixlore.dev>
References: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143#issuecomment-62795183
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code is wrong, makes wrong assumptions about the order of mounts. I'm not interested in this approach anymore, rather having systemd/initrd in master :) I'm leaving this open as a feature request. On my desktop I currently modify the stage-1 by hand.
