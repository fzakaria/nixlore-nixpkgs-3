From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: make user configurable
Date: Sun, 25 Aug 2019 11:24:43 +0000
Message-ID: <67393.c524622257@nixpkgs.nixlore.dev>
In-Reply-To: <67393@nixpkgs.nixlore.dev>
References: <67393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67393#issuecomment-524622257
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pstch Thanks for your review! I've incorporated the change to the description you suggested.

@aanderse I'm running Transmission (together with Sonarr, Radarr and Jackett) in a NixOS container which also runs an OpenVPN client. My downloads directory is mounted from the host to the container and transmission is configured to run in an user account that is also present on the host system. I would have preferred a user mapping on the container level, but the OpenVPN client requires root.
