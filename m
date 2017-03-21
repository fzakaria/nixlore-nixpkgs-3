From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex fails to start due to permissions problem
Date: Tue, 21 Mar 2017 19:20:26 +0000
Message-ID: <24090.c288189806@nixpkgs.nixlore.dev>
In-Reply-To: <24090@nixpkgs.nixlore.dev>
References: <24090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24090#issuecomment-288189806
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry-picked onto local branch based on nixos-17.03-small, same error (and fails when run as a service).

@pjones (or anyone with plex working) can you run "LD_DEBUG=libs /nix/store/.../usr/lib/plexmediaserver/Plex\ Media\ Server" to show what's different? Are you on NixOS?
