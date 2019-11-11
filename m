From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/graphical.nix: Drop systemWide pulseaudio in iso
Date: Mon, 11 Nov 2019 20:22:11 +0000
Message-ID: <73232.c552599455@nixpkgs.nixlore.dev>
In-Reply-To: <73232@nixpkgs.nixlore.dev>
References: <73232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73232#issuecomment-552599455
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the users of `graphical.nix` ever use a root user?
It appears `Demo user account` is what's used in `demo.nix`, so I'm not sure this was ever needed.
