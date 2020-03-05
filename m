From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goattracker: init at 2.75
Date: Thu, 05 Mar 2020 12:43:13 +0000
Message-ID: <81025.c595209557@nixpkgs.nixlore.dev>
In-Reply-To: <81025@nixpkgs.nixlore.dev>
References: <81025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81025#issuecomment-595209557
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an alternative release with stereo support, do you think you could package that one too?
https://sourceforge.net/projects/goattracker2/files/GoatTracker%202%20Stereo/

If the build process is the same, the easiest way is probably to have an optional `isStereo ? false` argument and adjust the pname, src and version accordingly (its version is always 1 higher than the regular release's).
