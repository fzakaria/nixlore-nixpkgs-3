From: "dlukes" <dlukes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde5 plasma segfaults when using slim dm
Date: Tue, 24 Nov 2015 10:00:35 +0000
Message-ID: <11241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11241
X-GitHub-Login: dlukes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the title says :) Mouse works, the errors are reported in GUI windows, but there's no shell. I know sddm is recommended, so perhaps slim is not even expected to work? In that case, it might be useful to just state it for the record here and close the issue.

Tested using both channels/nixos-15.09 and channels/unstable (`16.03.git.7ae05edM (Emu)`). Here's my [`configuration.nix`](https://github.com/dlukes/dotfiles/blob/master/configuration.nix), in case it's of any help. I've manually added a few packages to my nixpkgs, but that shouldn't be the issue, they aren't related to Qt or the GUI at all.

Anticipating a possible follow-up question: I thought the `kde4.*` packages in my config might be to blame, so I tested the whole setup without them; same story.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11241
