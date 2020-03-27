From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: local profile handling fixed
Date: Fri, 27 Mar 2020 12:16:00 +0000
Message-ID: <77524.c604967922@nixpkgs.nixlore.dev>
In-Reply-To: <77524@nixpkgs.nixlore.dev>
References: <77524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77524#issuecomment-604967922
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, if it looks in the nix store by default instead of `/etc/firejail` what about creating a corresponding `program.local` file inside the nix store that includes `/etc/firejail/program.local`? That way we don't have to modify the existing files and it should be able to find both maybe?
