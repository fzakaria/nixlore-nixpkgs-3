From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsx2: GS plugin failed to open
Date: Mon, 11 Jun 2018 20:36:27 +0000
Message-ID: <40834.c396378552@nixpkgs.nixlore.dev>
In-Reply-To: <40834@nixpkgs.nixlore.dev>
References: <40834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40834#issuecomment-396378552
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug window, which automatically opens when I start PCSX2, still crashes it from time to time. The error message regarding missing plugins at `/nix/store/92...` above still opens on every start up and the folder it complains about doesn't change.

When I select an ISO and a BIOS with the correct version, it works though :+1: 
I still have some graphical issues, but I can play the game itself. So I guess PCSX2 just didn't fix the plugin path itself, when I submitted this issue :)

Do you want me to keep it open to track the error/debug message behaviour described above?
