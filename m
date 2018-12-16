From: "arafangion" <arafangion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress-full, nixos.qt5.full, and qtquickcontrols conflict
Date: Sun, 16 Dec 2018 07:47:46 +0000
Message-ID: <51989.c447623988@nixpkgs.nixlore.dev>
In-Reply-To: <51989@nixpkgs.nixlore.dev>
References: <51989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51989#issuecomment-447623988
X-GitHub-Login: arafangion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @matthewbauer: That patch might work, I ended up setting up the priority explicitly for the packages I was using.

However, for which of dwarf-fortress-full, nixos.qt5.full, and qtquickcontrols would it resolve, or wouldn't it set the meta.priority to 10 for *all* of them, bringing us back to square one?
