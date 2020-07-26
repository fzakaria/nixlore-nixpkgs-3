From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapTools.makeSnap: init
Date: Sun, 26 Jul 2020 15:50:19 +0000
Message-ID: <63457.c664004666@nixpkgs.nixlore.dev>
In-Reply-To: <63457@nixpkgs.nixlore.dev>
References: <63457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63457#issuecomment-664004666
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to wrap my head around on how this works. You still need a machine running snap in order to build the final snap package, right? So, as snap is not (yet) working on NixOS, you cannot build snap packages on NixOS for now. Which would be quite valuable in order to provide packages for other distributions from a NixOS development machine.

**UPDATE:** Nevermind, just realized that the created squashfs file *is* the actual snap package. Sorry for the noise..
